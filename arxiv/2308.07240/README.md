# Formalization of `arXiv:2308.07240v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Paper**: Son Nguyen, *"The Cactus Group Property for Ordinal Sums of Disjoint Unions of Chains"*, `arXiv:2308.07240v1` (`https://arxiv.org/abs/2308.07240`).

**Umbrella module**: `Papers.arxiv_2308_07240` (`Papers/arxiv_2308_07240/`).

## Formalization Notes

**Source**: Son Nguyen, *"The Cactus Group Property for Ordinal Sums of Disjoint Unions of Chains"*, `arXiv:2308.07240v1` (`https://arxiv.org/abs/2308.07240`, `main.tex`).

---

### Statement Discrepancy in Proposition 4.12: Boundary Case $p = q - 1$ with $q \equiv 2 \pmod{3}$

1. **Compiled source location (`arXiv:2308.07240v1`)**:
   `main.tex`, Section 4, Proposition 4.12 (`\label{prop:D3}`, lines 817–826), and its restated version in Section 1 (lines 136–145).

2. **Explanation of discrepancy**:
   Proposition `\label{prop:D3}` characterizes cactus-compatibility for $n = 3$ as follows:
   > $(p, 3, q)$ is cactus-compatible if and only if
   > 1. $p > q - 1$, or
   > 2. $p = q - 1$ and $q \bmod n \neq 1, 3$ [with $n = 3$ understood].
   >
   > In particular, if $p \le q - 1$, $(p, 3, q)$ is not cactus-compatible.

   In Proposition `\label{thm:main-thm}` ($n > 3$), the inequality $p \le q - 1$ places $(p, n, q)$ into case (3) with $r = q + n - p \ge n + 1 > 4$, where the modular condition $(q \bmod n) > r - 1 \ge n$ cannot hold because $1 \le (q \bmod n) \le n$. For $n = 3$, however, $q + n - 4 = q - 1$, so the equality $p = q - 1$ satisfies $p \le q - 1$ while falling into case (2) rather than a nonexistent case (3). Whenever $p = q - 1$ and $q \equiv 2 \pmod{3}$ — for instance $(p, n, q) = (1, 3, 2)$ — condition (2) holds and $(p, 3, q)$ *is* cactus-compatible:
   - For $(p, n, q) = (1, 3, 2)$, any triple $(i, j, k)$ with $1 \le i$ and $i + 1 < j < k \le 6$ either satisfies $i \le 1$ or $k - j \le 1$ (so $(t_i q_{j,k})^2$ fixes all middle-summand labels by Lemma `\label{lem:bound}`), or equals $(i, j, k) = (2, 4, 6)$.
   - For $(i, j, k) = (2, 4, 6)$, both $t_2$ and $q_{4,6}$ act on the ordered set partition of any $D_\lambda \in \mathfrak{D}_3$ by swapping $1$ and $2$ (since $q \bmod 3 = 2$ and $\ell = 6 - 4 - 1 = 1$ in Corollary `\label{cor:q_jk-neck}`), so $(t_2 q_{4,6})^2$ acts as the identity permutation and fixes every label in $D_\lambda$.

   In addition, item (2) of `\label{prop:D3}` prints `$q~\text{mod}~n \neq 1, 3$` where $n = 3$ is the fixed middle cardinality in $(p, 3, q)$; the formalization writes the modulus `3` explicitly.

3. **Compiling Lean counterexamples** (in `namespace Papers.arxiv_2308_07240`):
   - `Papers.arxiv_2308_07240.isCactusCompatible_one_three_two` and `Papers.arxiv_2308_07240.exists_le_sub_one_and_isCactusCompatible_three` (`Papers/arxiv_2308_07240/CactusCompatibility.lean`) prove `IsCactusCompatible 1 3 2` with positive sizes $p = 1$, $q = 2$ satisfying $(1 : \mathbb{Z}) \le (2 : \mathbb{Z}) - 1$.
   - `Papers.arxiv_2308_07240.isLECactus_erratumThreeLayerPoset` and `Papers.arxiv_2308_07240.erratum_sigmaLex_counterexample` (`Papers/arxiv_2308_07240/Characterization.lean`) construct the concrete 6-element three-layer poset $C_1 \oplus (C_2 + C_1) \oplus A_2$ (`a = ![1, 3, 2]`, whose middle layer $C_2 + C_1 \in \mathfrak{D}_3$ realizes $(p, n, q) = (1, 3, 2)$ with $p \le q - 1$) and prove that the entire ordinal sum satisfies `Order.IsLECactus`.

4. **Sharp repaired Lean statements**:
   - `Papers.arxiv_2308_07240.isCactusCompatible_three_iff` (`Papers/arxiv_2308_07240/CactusCompatibility.lean`):
     `IsCactusCompatible p 3 q ↔ (q : ℤ) - 1 < p ∨ ((p : ℤ) = (q : ℤ) - 1 ∧ posMod q 3 ≠ 1 ∧ posMod q 3 ≠ 3)`.
   - `Papers.arxiv_2308_07240.not_isCactusCompatible_three_of_lt_sub_one` (`Papers/arxiv_2308_07240/CactusCompatibility.lean`): proves the sharp strict-inequality corollary `(p : ℤ) < (q : ℤ) - 1 → ¬ IsCactusCompatible p 3 q` (alongside `Papers.arxiv_2308_07240.not_isCactusCompatible_of_le_sub_one` for $3 < n$).

## Source & Attribution

- **Title**: *The Cactus Group Property for Ordinal Sums of Disjoint Unions of Chains*
- **Author / Creator**: Son Nguyen (University of Minnesota - Twin Cities)
- **Source**: https://arxiv.org/abs/2308.07240 (`arXiv:2308.07240v1`, posted 2023-08-14; staged LaTeX source in `main.tex`)
- **Copyright**: Copyright © 2023 Son Nguyen, retained under the license below.
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided without warranties of any kind, as set forth in Section 5 (Disclaimer of Warranties and Limitation of Liability) of CC BY 4.0.
- **Adaptation / Modification Notice**: The Lean 4 modules under `Papers/arxiv_2308_07240/` together with `Papers/arxiv_2308_07240/`, and `README.md` constitute an AI-generated formalization adapted and translated into Lean 4 from the source preprint `arXiv:2308.07240v1`.
- **Non-Endorsement Notice**: Nothing in this formalization or accompanying documentation implies endorsement by the original author or licensor.

## Mathematical Scope

Every mathematical definition, lemma, proposition, theorem, corollary, and figure example in `arXiv:2308.07240v1` (Sections 1–5) is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external pillar axioms, and zero conditional conjecture assumptions.

Conjecture 1.1 in Section 1 states the open conjecture of Chiang et al. that $d$-complete posets are LE-cactus as motivating context while referring to external literature for the definition of $d$-complete posets; no theorem in `arXiv:2308.07240v1` assumes it. Proposition 1.3 states non-LE-cactusness of $A_m \oplus P$ for $m > 3$ while Section 5 (line 870) notes the sharper bound $m \ge 3$ for any nonempty finite poset $P$; both `3 ≤ m` (`Papers.arxiv_2308_07240.not_isLECactus_antichainPoset_lexSum_of_three_le`) and `3 < m` (`Papers.arxiv_2308_07240.not_isLECactus_antichainPoset_lexSum_of_three_lt`) are proved.

## Section-to-Module Mapping

Foundational definitions and theorems for cactus groups (`CactusGroup`, `CactusOneIndexedGroup`, `CactusGroup.AdjGroup`, `CactusOneIndexedGroup.equivAdj`) and poset promotion, evacuation, and disjoint-union LE-cactus closure (`Order.LinearExtension`, `Order.LinearExtension.benderKnuth`, `Order.LinearExtension.promotion`, `Order.LinearExtension.jdtPromotion_eq_promotion`, `Order.LinearExtension.evacuation_mul_self`, `Order.LinearExtension.intervalEvacuation_mul_self`, `Order.IsLECactus`, `Order.IsLECactus.sum`) reside in the concrete leaf modules `PaperLib.GroupTheory.Cactus.Basic`, `PaperLib.GroupTheory.Cactus.Presentation`, `PaperLib.Order.Promotion.Basic`, and `PaperLib.Order.Promotion.Cactus`. Paper-specific modules under `Papers/arxiv_2308_07240/` place all definitions, theorems, and instances inside `namespace Papers.arxiv_2308_07240` and are organized as follows:

| Module | Source Coverage (`main.tex`) | Key Declarations (`Papers.arxiv_2308_07240.*`) |
|:--- |:--- |:--- |
| `ChainUnion.lean` | Sections 2.3, 2.5, 3, & 4.1 | `cactusOneIndexedHom`, `isLECactus_iff_exists_cactusOneIndexedHom`, `ChainUnionPoset`, `PartitionChainPoset`, `IsDisjointChainUnion`, `isDisjointChainUnion_iff_partition`, `IsDisjointChainUnion.isLECactus`, `sigmaBlockLabels`, `mem_sigmaBlockLabels_promotion`, `mem_sigmaBlockLabels_evacuation`, `inducedMidLE`, `IsCactusCompatible`, `inducedMidLE_cactusSq_of_le_or_sub_le` |
| `PermutationCriterion.lean` | Section 1 Remark (line 167) & Section 4 permutation model | `posMod`, `stdAdjPerm`, `shiftedAdjPerm`, `bkPromWord_stdAdjPerm_apply`, `bkEvacWord_stdAdjPerm_apply`, `bkEvacWord_shiftedAdjPerm_of_le`, `bkEvacWord_shiftedAdjPerm_of_lt`, `bkEvacWord_shiftedAdjPerm_of_ge`, `cyclicFlipPerm`, `bkIntervalWord_shiftedAdjPerm_eq_cyclicFlipPerm`, `IsPermCactusCompatible`, `isPermCactusCompatible_three_iff`, `isPermCactusCompatible_of_three_lt_iff` |
| `CactusCompatibility.lean` | Section 4 poset-level classifications & Section 5 necessity | `mem_sigmaBlockLabels_inducedMidLE_evacuation`, `mem_sigmaBlockLabels_inducedMidLE_intervalEvacuation_cyclicFlip`, `fixes_labels_tripleMidInl_iff_perm`, `isCactusCompatible_iff_perm`, `isCactusCompatible_of_isSumDecomposable`, `isCactusCompatible_of_three_lt_iff`, `not_isCactusCompatible_of_le_sub_one`, `isCactusCompatible_three_iff`, `not_isCactusCompatible_three_of_lt_sub_one`, `isCactusCompatible_one_three_two`, `isCactusCompatible_one`, `isCactusCompatible_two` |
| `IteratedOrdinalSum.lean` | Section 2.3 Figure 2, Section 4 iterated ordinal sums, & Section 5 right-summand preservation | `sigmaLexSplitOrderIso`, `sigmaLexTopSplitOrderIso`, `lexSumSnd_cactusSq_eq_of_isLECactus`, `isLECactus_lexSum_iff_fixes_lexSumFst`, `isLECactus_sigmaLex_of_forall_compatible`, `isLECactus_sigmaLex_lexSum_of_forall_compatible`, `not_isLECactus_antichainPoset_three_lexSum_fin_one` |
| `Characterization.lean` | Section 1, Section 2.2 Ferrers/SYT observation, Section 4, Section 5 (`D_{\mu_1} \oplus \dots \oplus D_{\mu_\ell} \oplus P`), & multi-layer benchmarks | `linearExtensionCellsEquivSYT`, `isLECactus_sigmaLex_iff`, `isLECactus_sigmaLex_padded_iff`, `isLECactus_sigmaLex_lexSum_iff`, `isLECactus_sigmaLex_lexSum_padded_iff`, `isLECactus_antichainPoset_one_lexSum`, `isLECactus_antichainPoset_two_lexSum`, `not_isLECactus_antichainPoset_lexSum_of_three_le`, `isLECactus_erratumThreeLayerPoset`, `isLECactus_condTwoFourLayerPoset`, `isLECactus_condThreeFiveLayerPoset`, `not_isLECactus_nonCactusFourLayerPoset` |

## Source Formalization Notes

See `## Formalization Notes` for details on Proposition 4.12: at the boundary $p = q - 1$ with $q \equiv 2 \pmod{3}$ (such as $(p, n, q) = (1, 3, 2)$), condition (2) holds and $(p, 3, q)$ is cactus-compatible, so the concluding sentence *"if $p \le q - 1$, $(p, 3, q)$ is not cactus-compatible"* requires strict inequality $p < q - 1$ (`Papers.arxiv_2308_07240.isCactusCompatible_one_three_two`, `Papers.arxiv_2308_07240.isLECactus_erratumThreeLayerPoset`, `Papers.arxiv_2308_07240.not_isCactusCompatible_three_of_lt_sub_one`).

## Verification

```bash
lake build --no-ansi -q PaperLib.GroupTheory.Cactus.Presentation PaperLib.Order.Promotion.Basic PaperLib.Order.Promotion.Cactus 'Papers.arxiv_2308_07240'
lake exe runLinter --no-build PaperLib.GroupTheory.Cactus.Presentation PaperLib.Order.Promotion.Basic PaperLib.Order.Promotion.Cactus 'Papers.arxiv_2308_07240'
lake exe module-system PaperLib.GroupTheory.Cactus.Presentation PaperLib.Order.Promotion.Basic PaperLib.Order.Promotion.Cactus 'Papers.arxiv_2308_07240'
lake exe axioms --module PaperLib.GroupTheory.Cactus.Presentation PaperLib.Order.Promotion.Basic PaperLib.Order.Promotion.Cactus 'Papers.arxiv_2308_07240'
```
