# Formalization of `arXiv:2308.03178`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Denys Slobodianiuk, *The set of limits of Riemann integral sums of a multifunction and Banach space geometry* (`arXiv:2308.03178`, `main.tex`). All definitions, theorems, lemmas, remarks, corollaries, and counterexamples across Sections 1–4 are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) using canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers, with zero `sorry`s and zero external megatheorems. One minor Case-1 formula overlap in the Section 2.2 $L_1[0, 1]$ example (plus two proof-step technical details) is documented with a disproof and sharp repair in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *The set of limits of Riemann integral sums of a multifunction and Banach space geometry*
- **Author(s)**: Denys Slobodianiuk
- **Copyright**: Copyright © 2023 Denys Slobodianiuk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.03178 (`arXiv:2308.03178v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- [Papers/arxiv_2308_03178/](Papers/arxiv_2308_03178/): Root export module for `Papers.arxiv_2308_03178`.
- [Defs.lean](Papers/arxiv_2308_03178/Defs.lean): Section 1 definitions (`IsNonemptyValued`, `IsBoundedMultifunction`, `multiNormBound`, `IsCompactValued`, `IsConvexValued`, `convMultifunction`, `multiSum`, `multiLimitSet`), singleton correspondence (`multiLimitSet_singleton`), Minkowski-hull commutation (`convexHull_multiSum`), Hausdorff limit lemmas, and linear-isometry invariance.
- [ConvexHullInvariance.lean](Papers/arxiv_2308_03178/ConvexHullInvariance.lean): Section 2 results — Kadets nontrivial-infratype theorem (`theorem 1`), Shevchenko quantitative estimate (`shevchenko_hausdorffDist_multiSum_le`), `I(F) = I(conv F)` equivalence (`infratype equivalence`) and non-B-convex necessity converse (`forall_multiLimitSet_conv_eq_iff_hasNontrivialInfratype`), compact-valued invariance via the approximation property (`Compact with approx`, `Isometric approx embedding`, `compact`), and `theorem 4` (`multiLimitSet_subset_conv_iff_forall_convex`).
- [KadetsExample.lean](Papers/arxiv_2308_03178/KadetsExample.lean): Section 2.2 $L_1[0, 1]$ counterexample (`kadets_prime_branch_collision` and repaired dyadic `kadetsDyadicF` proving `kadetsE 0 1 ∈ multiLimitSet kadetsDyadicF` and `¬ Convex ℝ (kadetsE 0 1)`).
- [LpOneCounterexample.lean](Papers/arxiv_2308_03178/LpOneCounterexample.lean): Section 3 elementary counterexample in $\ell^1$ (`lpOneCounterexample`, `exists_bounded_not_convex_limitSet_lpOne`, `exists_bounded_not_minkowskiConvex_multiLimitSet_lpOne`).
- [ConvexityOfLimits.lean](Papers/arxiv_2308_03178/ConvexityOfLimits.lean): Section 3 results — `InConvClass` (`CONV`), `InMulticonvClass` (`MULTICONV`), inclusion `MULTICONV ⊆ CONV`, `ℓ¹ ∉ CONV` and `ℓ¹ ∉ MULTICONV`, single-valued totally-bounded convexity (`totally bounded`), Rådström support embedding properties (`def-Randstr`, `embedding lemma`), `totally bounded F` (both Hausdorff-totally-bounded closure convexity and union-totally-bounded Minkowski convexity), and `theorem 7` (`inMulticonvClass_of_finiteDimensional`).
- [ExistenceOfLimit.lean](Papers/arxiv_2308_03178/ExistenceOfLimit.lean): Section 4 results — `IsMinkowskiStarShaped`, completeness and separability of `ConvexBody E` (`K(M)`), `star theorem` (`isMinkowskiStarShaped_multiLimitSet_of_isCompactValued`), finite-dimensional corollary (`nonempty_multiLimitSet_of_finiteDimensional`), infinite-dimensional bounded biorthogonal systems, and `empty` (`exists_convexValued_multiLimitSet_eq_empty_of_isBoundedBiorthogonal` and `exists_convexValued_multiLimitSet_eq_empty_of_not_finiteDimensional`).
- [Formalization Notes](#formalization-notes): Source discrepancies and proof-step corrections.

## Formalization Notes

The items below record discrepancies between the literal LaTeX text of `main.tex` (`arXiv:2308.03178`) and what holds mathematically, together with formal disproofs and sharp repairs in `Papers.arxiv_2308_03178` under standard Lean axioms.

1. **Section 2.2 — Prime-indexed branch collision and sum typo in the $L_1[0, 1]$ example (`main.tex:348-360`)**:
   - The piecewise definition of $F$ (`main.tex:348-352`) sets $F(x) = p\, E\bigl[\frac{2n-2}{2p}, \frac{2n}{2p}\bigr]$ whenever $x = \frac{2n-1}{2p}$ for a prime $p \in \mathbb{P}$ and $n \in \{1, \dots, p\}$. At $x = 1/2$, every odd prime $p$ with $n = (p+1)/2$ matches this condition with distinct sets; in particular, $(p=3, n=2)$ gives $3\,E[1/3, 2/3]$ whereas $(p=5, n=3)$ gives $5\,E[2/5, 3/5]$.
   - **Formal disproof**: `Papers.arxiv_2308_03178.kadets_prime_branch_collision` (`Papers/arxiv_2308_03178/KadetsExample.lean`) proves that $(3, 2)$ and $(5, 3)$ both evaluate to $x = 1/2$ while $(3 : \mathbb{R}) \cdot E[1/3, 2/3] \neq (5 : \mathbb{R}) \cdot E[2/5, 3/5]$ in $L_1[0, 1]$.
   - **Typo (`main.tex:360`)**: the displayed formula $S(F, \Gamma_p, T_p) = \sum_{i=1}^p \|\Delta_i^p\| \xi_i^p$ omits $F$ and writes $\|\Delta_i^p\|$ for the subinterval length $|\Delta_i^p| = 1/p$.
   - **Sharp repair**: replacing the prime index $p \in \mathbb{P}$ with powers of two $p = 2^k$ ($k \ge 1$) yields mutually disjoint midpoints $\frac{2n-1}{2^{k+1}}$ (`Papers.arxiv_2308_03178.kadetsDyadic_index_unique`), giving the well-defined bounded multifunction `Papers.arxiv_2308_03178.kadetsDyadicF` with `kadetsE 0 1 ∈ multiLimitSet kadetsDyadicF`, `¬ Convex ℝ (kadetsE 0 1)`, and `¬ (multiLimitSet kadetsDyadicF ⊆ multiLimitSet (convMultifunction kadetsDyadicF))`.

2. **Section 2.2 — Set-image additivity in Lemma `Compact with approx` (`main.tex:288-294`)**:
   - In the proof of Lemma `Compact with approx`, the displayed steps write $(P_A^\varepsilon + Q_A^\varepsilon)(A) = P_A^\varepsilon(A) + Q_A^\varepsilon(A)$ (treating image under $P + Q$ as equal to the Minkowski sum of images). For non-singleton sets $A$ and nonzero $P, Q$, only the inclusion $(P + Q)'' A \subseteq P'' A + Q'' A$ holds in general.
   - Lemma `Compact with approx` itself holds unconditionally under its stated hypotheses and is proved directly via the pointwise decomposition $u - v = (T u - T v) + (Q u - Q v)$ (`‖u - v‖ ≤ ‖T u - T v‖ + ‖Q u‖ + ‖Q v‖`) in `Papers.arxiv_2308_03178.multiLimitSet_conv_eq_of_hasApproximationProperty` (`Papers/arxiv_2308_03178/ConvexHullInvariance.lean`).

3. **Section 4 — Mesh bound in Theorem `empty` (`main.tex:530,540`)**:
   - In the proof of Theorem `empty`, choosing $d(\Gamma_m) < \frac{1}{2|T_n|}$ (`main.tex:530`) bounds the sum of subinterval lengths with tags in $T_n$ by $|T_n|\,d(\Gamma_m)$ (`main.tex:540`). Because adjacent closed subintervals of a partition share an endpoint, a single tag $t \in T_n$ can belong to at most $2$ subintervals of $\Gamma_m$, giving up to $2|T_n|$ subintervals (`tag_eq_card_le_two`).
   - Theorem `empty` itself holds unconditionally; using the stronger mesh threshold $d(\Gamma_m) < \frac{1}{4|T_n|}$ yields $1 - 2|T_n|\,d(\Gamma_m) > \frac{1}{2}$ and completes the proof in `Papers.arxiv_2308_03178.exists_convexValued_multiLimitSet_eq_empty_of_isBoundedBiorthogonal` (`Papers/arxiv_2308_03178/ExistenceOfLimit.lean`).
