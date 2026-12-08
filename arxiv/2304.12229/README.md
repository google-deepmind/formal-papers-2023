# Formalization of `arXiv:2304.12229v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Zohreh Aliabadi and Tekgül Kalaycı, *"A note on the hull and
linear complementary pair of cyclic codes"* ([`arXiv:2304.12229v1`](https://arxiv.org/abs/2304.12229)),
verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) using
canonical finite-field, cyclotomic coset, and cyclic linear code carriers in `Mathlib` and
`PaperLib`. All compiled definitions, propositions, lemmas, theorems, corollaries, remarks,
and concrete examples in `main.tex` are formalized, with five
compiled-source discrepancies explicitly counterexemplified and sharply repaired in
`## Formalization Notes` and [`Errata.lean`](Papers/arxiv_2304_12229/Errata.lean).

## Source & Attribution

- **Title**: *A note on the hull and linear complementary pair of cyclic codes*
- **Author(s)**: Zohreh Aliabadi, Tekgül Kalaycı
- **Copyright**: Copyright © 2023 Zohreh Aliabadi, Tekgül Kalaycı (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12229 (`arXiv:2304.12229v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Map

Every declaration for this paper lives inside `namespace Papers.arxiv_2304_12229` and is
re-exported through [`Papers/arxiv_2304_12229/`](Papers/arxiv_2304_12229/):

| Module | Scope (`main.tex`) | Key Formalized Results |
| :--- | :--- | :--- |
| [`Preliminaries.lean`](Papers/arxiv_2304_12229/Preliminaries.lean) | §2 (L83–150) | `eq_factor`, `eq_factor_transversal`, `lemma_self`, `eq_rewritten_repaired`, `prop_tracerepr`, `prop_tracerepr_units`, `thm_zerotrace_repaired`, `thm_zerotrace_of_ne_zero`, `exists_splittingField_isPrimitiveRoot`, `exists_extension_isPrimitiveRoot` |
| [`LCDCyclic.lean`](Papers/arxiv_2304_12229/LCDCyclic.lean) | §3 (L151–215) | `thm_lcd_transversal`, `thm_lcd`, `thm_lcd_basicDualZero`, `thm_lcd_of_neg_mem`, `remark_lcd_self_reciprocal`, `cor_sr`, `example_binary_length_nine_factorization`, `example_binary_length_nine_all_lcd`, `example_ternary_length_ten_factorization`, `example_ternary_length_ten_all_lcd` |
| [`OneDimHull.lean`](Papers/arxiv_2304_12229/OneDimHull.lean) | §4 (L217–350) | `thm_genint`, `lemma_linindep_units`, `lemma_linindep`, `thm_ouronedimhull_repaired`, `thm_ouronedimhull_partition`, `cor_bintern`, `cor_bintern_arbitrary_length`, `thm_hull_arbitrary_length`, `thm_hull_arbitrary_length_repaired` |
| [`LCPCyclic.lean`](Papers/arxiv_2304_12229/LCPCyclic.lean) | §5 (L352–414) | `lemma_bzint`, `thm_lcpofcycliccodes_arbitrary_length`, `thm_lcpofcycliccodes`, `remark_lcp_genPoly`, `remark_lcp_parityCheckPoly_reciprocal`, `thm_ell_intersection`, `thm_ell_intersection_subset` |
| [`Errata.lean`](Papers/arxiv_2304_12229/Errata.lean) | Source counterexamples | `erratum_eq_rewritten_counterexample`, `erratum_thm_zerotrace_counterexample`, `erratum_thm_lcd_minimal_leaders_counterexample`, `erratum_ouronedimhull_clause_i_always_false`, `erratum_ouronedimhull_nonempty_counterexample`, `erratum_ouronedimhull_clause_ii_counterexample`, `erratum_arbitrary_length_hull_counterexample` |

Reusable finite-field cyclotomic coset and cyclic-code basic-dual-zero theory imported by these
modules lives in `PaperLib.FieldTheory.Finite.CyclotomicCoset` and
`PaperLib.InformationTheory.Coding.CyclicHull`.

## Source Correspondence Table

| Compiled Result (`main.tex`) | Lean Declaration(s) | Status / Notes |
| :--- | :--- | :--- |
| Eq. (1) (`main.tex:110-112`) | `eq_factor`, `eq_factor_transversal` | Faithful |
| Lemma 1 (`main.tex:113-121`) | `lemma_self` | Faithful (`IsNormSelfReciprocal ↔ B_i = B_{-i}`) |
| Eq. (2) (`main.tex:122-125`) | `eq_rewritten_repaired`, `erratum_eq_rewritten_counterexample` | Repaired (one representative per opposite pair; Formalization Notes §1) |
| Proposition 2 (`main.tex:139-143`) | `prop_tracerepr`, `prop_tracerepr_units` | Faithful |
| Theorem 1 (`main.tex:145-150`) | `thm_zerotrace_repaired`, `thm_zerotrace_of_ne_zero`, `erratum_thm_zerotrace_counterexample` | Repaired (`λ_j ≠ 0` required for $\lvert B_j \rvert < m$; Formalization Notes §2) |
| Theorem 2 (`main.tex:154-156`) | `thm_lcd_transversal`, `thm_lcd`, `thm_lcd_of_neg_mem`, `erratum_thm_lcd_minimal_leaders_counterexample` | Repaired via `ZMod.oppositeLeader` / symmetric-transversal hypothesis (Formalization Notes §3) |
| Remark 1 on $h^*, g$ self-reciprocity (`main.tex:195-199`) | `remark_lcd_self_reciprocal`, `remark_lcd_self_reciprocal_of_isPrimitiveRoot`, `reciprocal_genPoly_eq_div_reciprocal_parityCheckPoly` | Faithful |
| Corollary 3 (`main.tex:201-203`) | `cor_sr`, `cor_sr_transversal` | Faithful |
| Binary $n = 9$ & ternary $n = 10$ examples (`main.tex:207-215`) | `example_binary_length_nine_factorization`, `example_binary_length_nine_all_lcd`, `example_ternary_length_ten_factorization`, `example_ternary_length_ten_all_lcd` | Faithful (includes irreducibility and self-reciprocity of every factor; note `m = 9`/`10` on `main.tex:209,211` refers to code length $n = 9, 10$) |
| Theorem 3 (`main.tex:225-227`) | `thm_genint`, `thm_genint_of_genPoly` | Faithful |
| Lemma 4 (`main.tex:262-265`) | `lemma_linindep_units`, `lemma_linindep` | Faithful |
| Theorem 4 (`main.tex:283-290`) | `thm_ouronedimhull_repaired`, `thm_ouronedimhull_partition`, `thm_ouronedimhull_basicDualZero_partition`, `erratum_ouronedimhull_*` | Repaired (uniqueness modulo opposite-closed core $T_1$ and $\alpha^{i_j} \notin T_1$; Formalization Notes §4) |
| Corollary 5 (`main.tex:324-326`) | `cor_bintern`, `cor_bintern_arbitrary_length` | Faithful (generalized to arbitrary coprime lengths) |
| Theorem 5 (arbitrary-length hull, `main.tex:342-350`) | `thm_hull_arbitrary_length`, `thm_hull_arbitrary_length_repaired`, `erratum_arbitrary_length_hull_counterexample` | Repaired (`Disjoint T₁ T₂` and `oppositeLeader` guards; Formalization Notes §5) |
| Lemma 6 (`main.tex:356-359`) | `lemma_bzint_leaders`, `lemma_bzint` | Faithful |
| Theorem 6 (`main.tex:380-382`) | `thm_lcpofcycliccodes_leaders`, `thm_lcpofcycliccodes_arbitrary_length`, `thm_lcpofcycliccodes` | Faithful |
| Remark 3 on $g_C g_D = x^n - 1$ (`main.tex:393-399`) | `remark_lcp_genPoly`, `remark_lcp_parityCheckPoly_reciprocal` | Faithful |
| Theorem 7 ($\ell$-intersection, `main.tex:401-405`) | `thm_ell_intersection_leaders`, `thm_ell_intersection`, `thm_ell_intersection_subset` | Faithful |

## Formalization Notes

During formalization of `arXiv:2304.12229v1` (`main.tex`), five
mathematical discrepancies were identified in compiled statements under the paper's §1–§2 standing
hypotheses ($\gcd(n, q) = 1$, $q$ a prime power). Each is explicitly refuted by a concrete
counterexample in [`Errata.lean`](Papers/arxiv_2304_12229/Errata.lean) under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) and sharply repaired in the corresponding section module.

### 1. Double-Counting of Opposite Pairs in Equation (2)

- **Compiled source location**: `main.tex:122-125` (`arXiv:2304.12229v1`), Eq. (2).
- **Compiled claim**: With $T_1 = \{\alpha^{i_j} \mid B_j = B_{-j}\}$ and $T_2 = T \setminus T_1$,
  $$x^n - 1 = \prod_{\alpha^{i_j} \in T_1} m_{\alpha^{i_j}}(x) \prod_{\alpha^{i_j} \in T_2} m_{\alpha^{i_j}}(x)\, m_{\alpha^{i_j}}^{\ast}(x).$$
- **Discrepancy**: Whenever $T_2 \neq \emptyset$, each non-self-opposite pair $\{\alpha^{i_j}, \alpha^{-i_j}\}$ appears twice inside $T_2$, so the right-hand side squares every $m_{\alpha^{i_j}}(x) m_{\alpha^{i_j}}^{\ast}(x)$ pair and has degree $n + \sum_{\alpha^{i_j} \in T_2} \deg m_{\alpha^{i_j}} > n$. (Also note the minor index subscript typo $B_j = B_{-j}$ for $B_{i_j} = B_{-i_j}$ on line 122.)
- **Counterexample**: `Papers.arxiv_2304_12229.erratum_eq_rewritten_counterexample` (`F = GaloisField 2 2`, $q = 4$, $n = 3$, canonical minimal leaders $L = \{0, 1, 2\}$, where $L_1 = \{0\}$ and $L_2 = \{1, 2\}$ give degree $5 \neq 3$).
- **Sharp repair**: `Papers.arxiv_2304_12229.eq_rewritten_repaired` in [`Preliminaries.lean`](Papers/arxiv_2304_12229/Preliminaries.lean), restricting the second product to one representative per opposite pair (`l.val < (ZMod.oppositeLeader n q L l).val`).

### 2. Omitted Nonzero-Scalar Hypothesis in Theorem 1

- **Compiled source location**: `main.tex:145-150` (`arXiv:2304.12229v1`), Theorem 1 (citing Güneri, *Finite Fields Appl.* 10 (2004), Theorem 2.5).
- **Compiled claim**: For all $\lambda_1, \ldots, \lambda_t \in \mathbb{F}_{q^m}$,
  $\mathrm{Tr}_{q^m/q}(\lambda_1 x^{i_1} + \cdots + \lambda_t x^{i_t}) = 0$ for all $x \in \mathbb{F}_{q^m}$
  if and only if $|B_j| = \delta_j < m$ and $\mathrm{Tr}_{q^m / q^{\delta_j}}(\lambda_j) = 0$ for all $1 \le j \le t$.
- **Discrepancy**: If $\lambda_j = 0$ for an index $j$ with $|B_j| = m$, the term $\lambda_j x^{i_j}$ vanishes identically regardless of $|B_j|$, so the forward implication to $|B_j| < m$ fails whenever any $\lambda_j = 0$ (even if the full coefficient tuple $\lambda$ is nonzero).
- **Counterexample**: `Papers.arxiv_2304_12229.erratum_thm_zerotrace_counterexample` (`F = ZMod 2`, `E = GaloisField 2 2`, $m = 2$, $n = 3$, $t = 2$, exponents $k = [1, 3]$, and nonzero scalar tuple $\lambda = [0, \lambda_0]$ with $\lambda_0 \neq 0$ and $\mathrm{Tr}_{4/2}(\lambda_0 x^3) = 0$, where $|B_1| = 2 \not< 2$).
- **Sharp repair**: `Papers.arxiv_2304_12229.thm_zerotrace_repaired` (removing $|B_j| < m$ for arbitrary scalars $\lambda_j$) and `Papers.arxiv_2304_12229.thm_zerotrace_of_ne_zero` (restoring $|B_j| < m$ under `∀ j, lam j ≠ 0`) in [`Preliminaries.lean`](Papers/arxiv_2304_12229/Preliminaries.lean).

### 3. Non-Opposite Representative Caveat in Theorem 2

- **Compiled source location**: `main.tex:154-156` (`arXiv:2304.12229v1`), Theorem 2.
- **Compiled claim**: For any set $\{i_1, \ldots, i_t\}$ of $q$-cyclotomic coset leaders modulo $n = q^m - 1$, $C$ is LCD if and only if $\alpha^{i_j} \in \mathrm{BZ}(C^\perp)$ implies either $B_j = B_{-j}$ or $\alpha^{-i_j} \in \mathrm{BZ}(C^\perp)$.
- **Discrepancy**: For standard transversals such as the canonical minimal coset leaders $B(n, q)$, the negated exponent $-i_j \bmod n$ need not belong to $\{i_1, \ldots, i_t\}$ when $B_{i_j} \neq B_{-i_j}$; hence $\alpha^{-i_j}$ may fail to lie in $T$ or $\mathrm{BZ}(C^\perp) \subseteq T$ even when $C$ is LCD. What holds for an arbitrary transversal is that the unique transversal representative $l' \in L$ of $B_{-i_j}$ (`ZMod.oppositeLeader`) satisfies $\alpha^{l'} \in \mathrm{BZ}(C^\perp)$.
- **Counterexample**: `Papers.arxiv_2304_12229.erratum_thm_lcd_minimal_leaders_counterexample` (`F = ZMod 2`, $m = 3$, $n = 7$, canonical minimal leaders $B(7, 2) = \{0, 1, 3\}$, and the LCD code $C = \langle X - 1 \rangle$, where $1 \in S(C^\perp)$, $B_1 \neq B_{-1}$, yet $\alpha^{-1} = \alpha^6 \notin \mathrm{BZ}(C^\perp)$).
- **Sharp repair**: `Papers.arxiv_2304_12229.thm_lcd` and `Papers.arxiv_2304_12229.thm_lcd_basicDualZero` using `ZMod.oppositeLeader`, together with `Papers.arxiv_2304_12229.thm_lcd_of_neg_mem` proving the literal $\alpha^{-i_j}$ condition on transversals satisfying $-l \in L$ whenever $B_l \neq B_{-l}$, in [`LCDCyclic.lean`](Papers/arxiv_2304_12229/LCDCyclic.lean).

### 4. Global Uniqueness and Missing Exclusion Guards in Theorem 4

- **Compiled source location**: `main.tex:283-290` (`arXiv:2304.12229v1`), Theorem 4.
- **Compiled claim**: For $n = q^m - 1$, $h(C) = 1$ if and only if:
  (i) there exists a unique $1 \le j \le t$ such that $|B_j| = 1$ and $B_j \cap B_{-j} = \emptyset$, and
  (ii) $\mathrm{BZ}(C^\perp) = T_1 \cup \{\alpha^{i_j}\}$ where $T_1 \subset T$ is closed under opposite cosets ($B_h = B_{-h}$ or $\alpha^{-i_h} \in T_1$).
- **Discrepancy**:
  1. **Part (i)**: Coset leaders $l \in L$ with $|B_l| = 1$ and $B_l \cap B_{-l} = \emptyset$ always occur in opposite pairs $\{l, \mathrm{opp}(l)\}$, so their total count in any transversal $L$ is always even and can never equal $1$. Thus condition (i) as quantified over $1 \le j \le t$ is vacuously false for every $(n, q)$ even when one-dimensional hull cyclic codes exist.
  2. **Part (ii)**: Even after weakening part (i) to existence of $j$, omitting $\alpha^{i_j} \notin T_1$ (equivalently $\alpha^{-i_j} \notin \mathrm{BZ}(C^\perp)$) allows $T_1$ to already contain both $\alpha^{i_j}$ and $\alpha^{-i_j}$, making $C$ LCD ($h(C) = 0$) while still satisfying $\mathrm{BZ}(C^\perp) = T_1 \cup \{\alpha^{i_j}\}$. (Additionally, the non-minimal-leader caveat from Section 3 applies to $\alpha^{-i_h} \in T_1$.)
- **Counterexamples**:
  - `Papers.arxiv_2304_12229.erratum_ouronedimhull_clause_i_always_false` (general parity refutation via `ZMod.even_card_filter_card_eq_one_and_disjoint`);
  - `Papers.arxiv_2304_12229.erratum_ouronedimhull_nonempty_counterexample` (exhibits a $1$-dimensional hull cyclic code over `GaloisField 2 2` at $n = 3$ where clause (i) fails);
  - `Papers.arxiv_2304_12229.erratum_ouronedimhull_clause_ii_counterexample` (`F = GaloisField 2 2`, $n = 3$, $C = \langle X - 1 \rangle$, $T_1 = \{\omega, \omega^2\} \subset T$, $j = 1$, satisfying every clause-(ii) hypothesis while $h(C) = 0$).
- **Sharp repair**: `Papers.arxiv_2304_12229.thm_ouronedimhull_repaired`, `Papers.arxiv_2304_12229.thm_ouronedimhull_partition`, and `Papers.arxiv_2304_12229.thm_ouronedimhull_basicDualZero_partition` in [`OneDimHull.lean`](Papers/arxiv_2304_12229/OneDimHull.lean), requiring uniqueness within $\mathrm{BZ}(C^\perp)$ modulo its opposite-leader closed core $T_1$ and requiring $\alpha^{i_j}, \alpha^{\mathrm{opp}(i_j)} \notin T_1$.

### 5. Missing Disjointness Guard in Theorem 5 (Arbitrary-Length Hull)

- **Compiled source location**: `main.tex:342-350` (`arXiv:2304.12229v1`), Theorem 5.
- **Compiled claim**: If $\mathrm{BZ}(C^\perp) = T_1 \cup T_2$ with (i) every $\alpha^{i_j} \in T_1$ satisfying $B_j = B_{-j}$ or $\alpha^{-i_j} \in T_1$, and (ii) every $\alpha^{i_j} \in T_2$ satisfying $B_j \cap B_{-j} = \emptyset$ and $\alpha^{-i_j} \notin T_2$, then $\mathrm{BZ}(\mathrm{Hull}(C)^\perp) = T_2$ and $h(C) = \sum_{\alpha^{i_j} \in T_2} |B_j|$.
- **Discrepancy**: Without assuming $T_1 \cap T_2 = \emptyset$ (`Disjoint T₁ T₂`), elements of $T_2$ can simultaneously belong to $T_1$, forcing their opposites into $T_1 \subseteq \mathrm{BZ}(C^\perp)$ and out of $\mathrm{BZ}(\mathrm{Hull}(C)^\perp)$ while still satisfying (i) and (ii). (On non-symmetric transversals, $\alpha^{-i_j}$ must also be interpreted via `ZMod.oppositeLeader`.)
- **Counterexample**: `Papers.arxiv_2304_12229.erratum_arbitrary_length_hull_counterexample` (`F = GaloisField 2 2`, $n = 3$, $C = \langle X - 1 \rangle$, $T_1 = \{\omega, \omega^2\}$, $T_2 = \{\omega\}$, where both (i) and (ii) hold yet $\mathrm{BZ}(\mathrm{Hull}(C)^\perp) = \emptyset \neq T_2$ and $h(C) = 0 \neq 1$).
- **Sharp repair**: `Papers.arxiv_2304_12229.thm_hull_arbitrary_length` and `Papers.arxiv_2304_12229.thm_hull_arbitrary_length_repaired` in [`OneDimHull.lean`](Papers/arxiv_2304_12229/OneDimHull.lean), adding `Disjoint` and `ZMod.oppositeLeader` closure/avoidance hypotheses.
