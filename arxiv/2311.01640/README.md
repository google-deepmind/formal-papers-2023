# Ehrhart Bounds for Panhandle and Paving Matroids through Enumeration of Chain Forests

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Danai Deligeorgaki, Daniel McGinnis, and Andrés R. Vindas-Meléndez, *"Ehrhart Bounds for Panhandle and Paving Matroids through Enumeration of Chain Forests"*, `arXiv:2311.01640v3` (`SecondArxivSubmission.tex`). Every compiled definition, lemma, claim, proposition, theorem, corollary, observation, remark, and worked example is formalized inside `namespace Papers.arxiv_2311_01640` and proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), using zero `sorry` and zero extra axioms.

## Source & Attribution

- **Title**: *Ehrhart Bounds for Panhandle and Paving Matroids through Enumeration of Chain Forests*
- **Author(s)**: Danai Deligeorgaki, Daniel McGinnis, Andrés R. Vindas-Meléndez
- **Copyright**: Copyright © 2026 Danai Deligeorgaki, Daniel McGinnis, Andrés R. Vindas-Meléndez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.01640 (`arXiv:2311.01640v3`); DOI: https://doi.org/10.1137/25m1738103; SIAM Journal on Discrete Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Full compiled-source coverage (`arXiv:2311.01640v3`)**:
  - **Theorem 1.1** (`isEhrhartPoly_panhandle`, `panhandle_ehrhartCount_eq`): factored Ehrhart polynomial formula $\ehr_{\mathrm{Pan}_{r,s,n}}(t) = \frac{n-s}{(n-1)!}\binom{t+n-s}{n-s}\varphi_{r,s,n}(t)$.
  - **Conjecture 1.2** (`card_cfRefinedSet_eq`): enumerative formula for $|\mathsf{CF}(q, s, k, \ell, m)|$, confirmed via the Section 4 sign-reversing bijection `signRevMap`.
  - **Theorem 1.3** (`panhandle_isEhrhartPositive`, plus specializations `minimalMatroid_isEhrhartPositive` at $s = r$ and `unif_isEhrhartPositive`): Ehrhart positivity of $\mathrm{Pan}_{r,s,n}$ for $1 \le r \le s < n$.
  - **Theorems 1.4 & 5.2** (`paving_isEhrhartPoly_and_coeff_le`, `paving_coeff_le_unif_fin`, `paving_coeff_le_unif`, `paving_ferroniEhrhartUpperBound`): Ferroni's Ehrhart-coefficient upper-bound conjecture $\ehr_M(t) \preceq \ehr_{U_{r,n}}(t)$ for paving matroids $M$ of rank $r$ on $n$ elements.
  - **Theorem 2.5** (`card_cfSet_eq`): Lah-number / Ferroni enumeration of $|\mathsf{CF}(q, s, k)|$.
  - **Theorem 5.6** (`relaxSet_ehrhartCount_eq`, `isEhrhartPoly_relaxSet`): Ehrhart polynomial shift under stressed-hyperplane relaxation.
  - **Remark 5.7** (`panhandleEhrhartPoly_sub_eq_relaxExcessPoly`, `panhandle_coeff_ge_prod_hypersimplex`, `exists_panhandle_coeff_ge_prod_hypersimplex`, `panhandle_isEhrhartPositive_of_upper`): stronger coefficient-wise bound $\ehr_{\Delta_{r-1,s} \times \Delta_{1,n-s}}(t) \preceq \ehr_{\mathrm{Pan}_{r,s,n}}(t)$ with strict inequality in degrees $1 \le d \le n - 1$.
  - **Observation 5.9** (`paving_coeff_le_unif_of_nonneg`) and **Corollary 5.10** (`relaxSet_isEhrhartPositive`): preservation of Ehrhart positivity under stressed-hyperplane relaxation for any finite matroid.
  - **Theorem 5.12** (`card_cfOneSet_eq`): enumerative formula for $|\mathsf{CF}^1(q + 1, s + 1, k + 1, \ell, m + 1)|$.
- **Boundary-convention erratum and typographical notes**: See [Formalization Notes](#formalization-notes) for the unqualified $\Pi_{a+1,a}^n = 1$ boundary convention in Section 2 (`elemSymRange_convention_erratum`). Note also minor typographical index prints in the source LaTeX (lines 1148, 1170, 1173, 1270, 1274, and 1553 print lower index `j - r + 1` in place of `r - j + 1`, and line 1172 omits `+ |A|`; the formalization follows the intended mathematical ranges from Lemma 3.7 and item (2) of Proposition 3.10).

## Reusable Matroid Foundations

Paper-independent matroid relaxation and panhandle carriers reside in reusable library modules built on `Mathlib` and `PaperLib.Combinatorics.Matroid.BasePolytopeEhrhart`:

- [`PaperLib/Combinatorics/Matroid/StressedHyperplane.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Matroid/StressedHyperplane.lean): subset relaxation (`Matroid.CanRelaxSet`, `Matroid.relaxSet`), stressed hyperplanes (`Matroid.IsStressedHyperplane`), equivalence with paving matroids (Ferroni–Nasr–Vecchi Prop. 3.16, Thm. 1.2, Cor. 3.17), rank formula, connectedness of `M.relaxSet H`, and finite relaxation chains `IsPaving.exists_relaxSet_chain_eq_unifOn`.
- [`PaperLib/Combinatorics/Matroid/Panhandle.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Matroid/Panhandle.lean): panhandle matroids `Matroid.panhandle`, realization as `relaxSet` of $U_{r-1,H_s} \oplus U_{1,H_s^{\mathrm{c}}}$, uniform specialization `Matroid.panhandle_eq_unif`, base polytope inequalities, lattice-point count, and `Matroid.FerroniEhrhartUpperBoundConjecture`.

## Paper Module Map

- [`Papers/arxiv_2311_01640/`](Papers/arxiv_2311_01640/): root module re-exporting all submodules below.
- [`ChainForests.lean`](Papers/arxiv_2311_01640/ChainForests.lean): ordered chain forests, leaders/trailers, natural order, weights, $\gamma(\mathcal{F}, \ell)$, $\mathsf{CF}(q, s, k)$, $\mathsf{CF}(q, s, k, \ell, m)$, and Section 2 examples.
- [`ValuedForests.lean`](Papers/arxiv_2311_01640/ValuedForests.lean): valued $A$-distinguished forests, weak compositions, $DCF(q, s)$, $DCF(q, s, k, \ell, m)$, $\mathsf{CF}^1$, and $DCF^1$.
- [`ElemSymRange.lean`](Papers/arxiv_2311_01640/ElemSymRange.lean): elementary symmetric range sums $\Pi^n_{a,b}$, Vieta/Pochhammer identities, interval splitting, and `elemSymRange_convention_erratum`.
- [`FactorPolynomials.lean`](Papers/arxiv_2311_01640/FactorPolynomials.lean): factor polynomials `varphiPoly` ($\varphi_{r,s,n}$) and `psiPoly` ($\psi_{r,s,n}$), degree bounds, and Chu–Vandermonde telescoping identities.
- [`EulerianBridge.lean`](Papers/arxiv_2311_01640/EulerianBridge.lean): mixed Eulerian simplicial expansion `eulerianMixedCoeff` and monomial-basis expansions of `varphiPoly` and `psiPoly`.
- [`BlockStartClaim.lean`](Papers/arxiv_2311_01640/BlockStartClaim.lean): internal block-start offsets, bracket-and-factor sequences, and Claim 2.13.
- [`DistinguishedForests.lean`](Papers/arxiv_2311_01640/DistinguishedForests.lean): Propositions 2.12 and 5.14 (`dcfRefinedSet_signed_sum_eq`, `dcfOneSet_signed_sum_eq`) and Example 2.14.
- [`EhrhartFormulas.lean`](Papers/arxiv_2311_01640/EhrhartFormulas.lean): box-bounded weak compositions, Theorem 1.1 (`isEhrhartPoly_panhandle`), Theorem 5.6 (`isEhrhartPoly_relaxSet`), and the Remark 5.7 difference identity (`panhandleEhrhartPoly_sub_eq_relaxExcessPoly`).
- [`PhiAlgorithm.lean`](Papers/arxiv_2311_01640/PhiAlgorithm.lean): Algorithm 1, forward map `phiMap`, inverse iteration `phiInvMap`, Examples 3.2, 3.3, and 3.8, and Lemmas 3.4–3.6.
- [`PhiBijection.lean`](Papers/arxiv_2311_01640/PhiBijection.lean): Lemma 3.7 (`algRevStep_algIter_succ`, `phiInvMap_phiMap`), image characterization (`IsInPhiImage`, `phiImageJ`), and Propositions 3.9, 3.10, 5.15, and 5.16.
- [`PanhandlePositivity.lean`](Papers/arxiv_2311_01640/PanhandlePositivity.lean): Section 4 sign-reversing involution `signRevMap`, proofs of Conjecture 1.2 (`card_cfRefinedSet_eq`), Theorem 2.5 (`card_cfSet_eq`), positivity of `varphiPoly`, and Theorem 1.3 (`panhandle_isEhrhartPositive`).
- [`PavingUpperBound.lean`](Papers/arxiv_2311_01640/PavingUpperBound.lean): restriction of `signRevMap` to `dcfOneSet`, Theorem 5.12 (`card_cfOneSet_eq`), strict positivity of `psiPoly` and `relaxExcessPoly` (degrees $1 \le d \le n - 1$), Observation 5.9, Theorems 1.4 & 5.2, Corollary 5.10, and Remark 5.7.

## Formalization Notes

Reference source: `SecondArxivSubmission.tex` (`arXiv:2311.01640v3`).

### 1. Unqualified Boundary Convention $\Pi_{a+1,a}^n = 1$ (Section 2, line 652)

- **Compiled source location**: `SecondArxivSubmission.tex` (`arXiv:2311.01640v3`), Section 2, definition of $\Pi_{a,b}^n$ (lines 645–653, specifically line 652), affecting Conjecture 1.2 (lines 223, 679, 1197) and Theorem 5.12 (line 1476).
- **Discrepancy**: Line 651 defines $\Pi_{a,b}^0 = 1$ and $\Pi_{a,b}^n = 0$ if $n < 0$ or $n > b - a + 1$. Line 652 then adds: *"For certain choices of parameters in this paper, we sometimes encounter terms of the form $\Pi_{a+1,a}^n$. In this special case, we use the convention that $\Pi_{a+1,a}^n = 1$."* Without restricting to $n = 0$, setting $\Pi_{a+1,a}^n = 1$ for $n \neq 0$ conflicts with the $n < 0$ and $n > b - a + 1$ zero clauses at $b = a - 1$ (empty range) and falsifies Conjecture 1.2 and Theorem 5.12 at valid parameter choices satisfying $1 \le m \le k \le s$, $0 \le \ell \le s - 1$, and $q \ge 0$.
- **Formalized counterexamples (`elemSymRange_convention_erratum` in [`ElemSymRange.lean`](Papers/arxiv_2311_01640/ElemSymRange.lean))**:
  1. At $(q, s, k, \ell, m) = (0, 2, 2, 0, 1)$, $|\mathsf{CF}(0, 2, 2, 0, 1)| = 0$, whereas the $i = 0$ summand of Conjecture 1.2 contains $\Pi_{2,1}^{-1}$ ($a = 1$, $n = -1$). Evaluating $\Pi_{2,1}^{-1}$ as $1$ yields right-hand side $1 \neq 0$.
  2. At $(q, s, k, \ell, m) = (0, 2, 2, 1, 2)$ (enumerating $\mathsf{CF}^1(1, 3, 3, 1, 3)$), $|\mathsf{CF}^1(1, 3, 3, 1, 3)| = 0$, whereas the $i = 0$ summand of Theorem 5.12 contains $\Pi_{0,-1}^{-1}$ ($a = -1$, $n = -1$). Evaluating $\Pi_{0,-1}^{-1}$ as $1$ yields right-hand side $1 \neq 0$.
- **Repair formalized**: Keep the empty-product rule $\Pi_{a+1,a}^0 = 1$ and set $\Pi_{a+1,a}^n = 0$ for all $n \neq 0$ (`elemSymRange_zero`, `elemSymRange_neg`, `elemSymRange_of_lt` in [`ElemSymRange.lean`](Papers/arxiv_2311_01640/ElemSymRange.lean)). With this standard convention, `card_cfRefinedSet_eq` (`PanhandlePositivity.lean`), `card_cfSet_eq` (`PanhandlePositivity.lean`), and `card_cfOneSet_eq` (`PavingUpperBound.lean`) hold unconditionally across all stated integer parameter ranges.
