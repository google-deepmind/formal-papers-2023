# The Unimodular Equivalence of Sublattices in an $n$-Dimensional Lattice

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shikui Shang, *"The unimodular equivalence of sublattices in an $n$-dimensional lattice"*, `arXiv:2310.12519` (`2023-10-19`, initial arXiv release `arXiv:2310.12519v1`).

## Formalization Notes

Statement discrepancies and boundary-case conventions encountered while formalizing Shikui Shang, *"The unimodular equivalence of sublattices in an $n$-dimensional lattice"*, `arXiv:2310.12519v1` (`2023-10-19`, https://arxiv.org/abs/2310.12519).

---

### 1. Corollary 3.1 (`main.tex`, line 276)

- **Compiled source statement (`arXiv:2310.12519v1`, Section 3, Corollary 3.1, lines 275–276)**:
  For $m = p_1^{r_1} \cdots p_l^{r_l}$, $m_1 = p_1^{t_1} \cdots p_l^{t_l}$, and $m_2 = p_1^{r_1 - t_1} \cdots p_l^{r_l - t_l}$ with $2 t_k \le r_k$ ($1 \le k \le l$), the displayed formula writes
  $$
  f(m_1, m_2) = \prod_{1 \le k \le l,\, t_k \ne \frac{r_k}{2}} (p^{r_k - 2 t_k} + p^{r_k - 2 t_k - 1}),
  $$
  omitting the subscript $k$ on the prime base $p_k$.
- **Note**:
  Corollary 3.1 is obtained by combining Theorem 3.1 ($f_{(t_k, r_k - t_k)}(p_k) = p_k^{r_k - 2 t_k} + p_k^{r_k - 2 t_k - 1}$ for $2 t_k < r_k$ and $1$ for $2 t_k = r_k$) with the prime-component multiplicativity of Corollary 2.2 ($f(m_1, m_2) = \prod_{k=1}^l f_{(t_k, r_k - t_k)}(p_k)$). Each factor in the product depends on its own prime $p_k$. When $l \ge 2$ and two distinct primes appear with $2 t_k < r_k$, no single unindexed integer $p$ satisfies the displayed product: for $\Lambda = \mathbb{Z}^2 \subset \mathbb{R}^2$, $l = 2$, $(p_1, p_2) = (2, 3)$, $(r_1, r_2) = (1, 1)$, and $(t_1, t_2) = (0, 0)$ (so $m_1 = 1$, $m_2 = 6$), one has $f(1, 6) = (2 + 1)(3 + 1) = 12$, whereas replacing $p_k$ by any fixed $q \in \mathbb{N}$ gives $(q + 1)^2 \ne 12$.
- **Verified Lean counterexample**:
  `Papers.arxiv_2310_12519.ZLattice.invFactorClassCount_fin_two_ne_unindexed_prod` in [`SmallDim.lean`](Papers/arxiv_2310_12519/SmallDim.lean).
- **Amended Lean statements**:
  `Papers.arxiv_2310_12519.ZLattice.intInvFactorClassCount_fin_two_distinctPrimes`, `Papers.arxiv_2310_12519.ZLattice.invFactorClassCount_fin_two_distinctPrimes`, and `Papers.arxiv_2310_12519.ZLattice.invFactorClassCount_eq_prod_distinctPrimes_fin_two` in [`SmallDim.lean`](Papers/arxiv_2310_12519/SmallDim.lean), with product factor `p k ^ (r k - 2 * t k) + p k ^ (r k - 2 * t k - 1)`.

---

### 2. Section 4 Cutoff $k_0$ and Admissibility Display `(4.3)` (`main.tex`, lines 379–400)

- **Compiled source statement (`arXiv:2310.12519v1`, Section 4, lines 379–400)**:
  Line 379 defines $\eta_k = \eta_k(\beta, \delta)$ for $1 \le k \le n - 1$ (with $\beta_0 = \eta_0 = 0$). Line 387 defines
  $$
  k_0 = \min\{1 \le k \le n \mid r_1 < \eta_k\},
  $$
  and lines 389–392 rewrite `(4.1)`–`(4.2)` as
  $$
  \sum_{i=1}^k \alpha_i = \sum_{i=1}^{k-1} \beta_i + \eta_k \quad (1 \le k < k_0), \qquad
  \sum_{i=1}^k \alpha_i = \sum_{i=1}^{k-1} \beta_i + r_1 \quad (k_0 \le k \le n),
  $$
  followed by the four-branch difference display `(4.3)` on line 392:
  $$
  \alpha_k = \begin{cases}
    \eta_1, & k = 1, \\
    \beta_{k-1} + \eta_k - \eta_{k-1}, & 2 \le k \le k_0 - 1, \\
    \beta_{k_0 - 1} + r_1 - \eta_{k_0 - 1}, & k = k_0, \\
    \beta_{k-1}, & k_0 + 1 \le k \le n,
  \end{cases}
  $$
  which defines $T(r_1, \alpha, \beta)$ on line 394 for Theorem 4.2 `(4.5)` on line 399 (note also the minor summation-index typo $\sum_{i=1}^k \gamma_k$ for $\sum_{i=1}^k \gamma_i$ on line 384).
- **Note**:
  Two boundary-case conventions are needed for `(4.3)` to match `(4.1)`–`(4.2)` and make `(4.5)` hold:
  1. When $r_1 \ge \eta_{n-1}$, $\{1 \le k \le n - 1 \mid r_1 < \eta_k\}$ is empty while $\eta_n$ is not defined on line 379; lines 389–390 require the sentinel convention $\eta_n = +\infty$ so that $k_0 = n$.
  2. When $k_0 = 1$ (i.e., $r_1 < \eta_1$), the first branch ($k = 1$, giving $\alpha_1 = \eta_1$) and the third branch ($k = k_0$, giving $\alpha_1 = \beta_0 + r_1 - \eta_0 = r_1$) of `(4.3)` apply simultaneously to $k = 1$ and disagree because $r_1 < \eta_1$. Differencing lines 389–390 uniformly with $\beta_0 = \eta_0 = 0$ gives $\alpha_k = \beta_{k-1} + \eta_k - \eta_{k-1}$ for $1 \le k < k_0$ (which evaluates to $\eta_1$ whenever $k_0 \ge 2$) and $\alpha_1 = r_1$ when $k_0 = 1$. If the $k = 1$ branch $\alpha_1 = \eta_1$ is given precedence when $k_0 = 1$, then in dimension $n = 2$ for $\Lambda = \mathbb{Z}^2 \subset \mathbb{R}^2$, $\alpha = (0, 2)$, and any prime $p$, the $r_1 = 0, \beta = (2), \delta = (1)$ summand has $\eta_1 = 1 > 0 = r_1$ ($k_0 = 1$) and is excluded by $\alpha_1 = \eta_1$, causing the right-hand side of `(4.5)` to evaluate to $p^2$ instead of $f_{(0, 2)}(p) = p^2 + p$.
- **Verified Lean counterexample**:
  `Papers.arxiv_2310_12519.ZLattice.primePowerClassCount_fin_two_ne_literal_four_three` in [`Polynomiality.lean`](Papers/arxiv_2310_12519/Polynomiality.lean).
- **Amended Lean statements**:
  `ZLattice.etaCutoff`, `ZLattice.admissibleAlpha`, `ZLattice.admissibleAlpha_iff_prefix_sum`, `ZLattice.deltaSet`, `ZLattice.intPrimePowerClassCount_succ`, and `ZLattice.primePowerClassCount_eq_sum_descent` in [`Recurrence.lean`](Papers/arxiv_2310_12519/Recurrence.lean), and `ZLattice.exists_int_poly_primePowerClassCount` in [`Polynomiality.lean`](Papers/arxiv_2310_12519/Polynomiality.lean) (all under `namespace Papers.arxiv_2310_12519`).

## Source & Attribution

- **Title**: *The unimodular equivalence of sublattices in an $n$-dimensional lattice*
- **Author / Creator**: Shikui Shang
- **Copyright**: Copyright © 2023 Shikui Shang (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2310.12519 (`arXiv:2310.12519v1`, 2023-10-19)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source preprint is provided under `CC BY 4.0` without warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2310_12519/` and `Papers/arxiv_2310_12519/`, together with `README.md`, are an AI-generated formalization adapted from Shikui Shang's preprint `arXiv:2310.12519v1`, expressing its definitions, theorems, proofs, and minor boundary-case repairs in Lean 4.
- **Non-Endorsement Notice**: Nothing in this formalization constitutes or implies endorsement by Shikui Shang or any licensor of the original work.

## Scope

All definitions, theorems, propositions, lemmas, corollaries, and formalizable remarks in Sections 1–5 of `arXiv:2310.12519v1` (including the introductory Siegel bound, Baake's formula `(1.1)`, Zong–Gruber formulas `(1.2)`–`(1.3)`, and the Nguyen–Shparlinski asymptotic formula `(1.4)` with $O(V^{n - 1 + \varepsilon})$ remainder for every $\varepsilon > 0$) are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external megatheorems, and zero conditional conjecture hypotheses.

Full-rank lattices $\Lambda$ are modeled as discrete `ℤ`-submodules of finite-dimensional real normed or inner product spaces satisfying `[IsZLattice ℝ Λ]`, and sublattices $\Lambda^* \subseteq \Lambda$ are modeled via `ZLattice.Sublattice Λ` (carrying full-rank `[IsZLattice ℝ S]` and ambient inclusion `S ≤ Λ`). All declarations live inside `namespace Papers.arxiv_2310_12519`. Minor statement discrepancies in Corollary 3.1 and Section 4 `(4.3)` of `arXiv:2310.12519v1` are documented with compiling counterexamples in `## Formalization Notes`.

## Section-to-Module Mapping

All declarations below are qualified under `Papers.arxiv_2310_12519`:

| Source section (`arXiv:2310.12519v1`) | Module | Principal formalized results |
|:--- |:--- |:--- |
| Section 1 (Introduction: index, covolume, unimodular equivalence, Siegel's bound, Baake `(1.1)`, partitions, co-cyclicity) & Section 2.2 (HNF/SNF sets) | [`Defs.lean`](Papers/arxiv_2310_12519/Defs.lean) | `ZLattice.Sublattice`, `ZLattice.Sublattice.index`, `ZLattice.Sublattice.covolume_eq_index_mul_covolume`, `ZLattice.Sublattice.UnimodularEquiv`, `ZLattice.Sublattice.unimodularEquiv_iff_exists_gl_mul_mul`, `Matrix.IsRowHNF`, `Matrix.HNFSet`, `Matrix.IsSNF`, `Matrix.SNFSet`, `ZLattice.sublatticeEquivHNF`, `ZLattice.sublatticeCount_eq_sum_divisorTuples` (`(1.1)`), `ZLattice.sublatticeCount_le_pow_sq`, `ZLattice.PartitionTuple`, `ZLattice.Sublattice.IsCocyclic`, `ZLattice.Sublattice.isCocyclic_iff_exists_add` |
| Section 1 (`(1.2)`, `(1.4)`) & Section 5 ($q$-binomial polynomials, co-cyclic arithmetic functions, Dirichlet series, Euler product $\vartheta_n$) | [`Asymptotics.lean`](Papers/arxiv_2310_12519/Asymptotics.lean) | `ZLattice.primePowerSublatticeCount_eq_qBinom`, `ZLattice.primePowerSublatticeCount_cast_rat_eq_prod_Icc`, `QAnalogue.natDegree_polyQBinom_add_sub_one`, `QAnalogue.coeff_polyQBinom_sub_one`, `ArithmeticFunction.cocyclicCountArith`, `ZLattice.nguyenShparlinskiConst`, `ZLattice.hasProd_nguyenShparlinskiConst`, `ZLattice.isBigO_sum_cocyclicCountArith_sub` |
| Section 2.2–2.3 (minor GCDs $D_k(M)$, invariant factors $d_k(M)$, Theorem 2.3, Definition 2.1, Corollary 2.1) | [`NormalForms.lean`](Papers/arxiv_2310_12519/NormalForms.lean) | `Matrix.minorGcdAt`, `Matrix.invariantFactor`, `Matrix.snfMatrix`, `Matrix.exists_gl_mul_snfMatrix_mul_gl_of_rank_eq` (Theorem 2.3), `ZLattice.Sublattice.invariantFactor`, `ZLattice.Sublattice.quotientAddEquiv_pi_zmod`, `ZLattice.Sublattice.unimodularEquiv_iff_invariantFactor_eq`, `ZLattice.unimodularQuotientEquivSNF`, `ZLattice.InvFactorClass`, `ZLattice.invFactorClassEquivHNFInvFactorSet` (Corollary 2.1), `ZLattice.sublatticeCount_eq_sum_snfSet`, `ZLattice.PrimePowerClass` |
| Section 1 (`(1.2)`–`(1.3)`), Section 2.1 (Theorem 2.1), & Section 2.2 (Theorem 2.2) | [`Multiplicativity.lean`](Papers/arxiv_2310_12519/Multiplicativity.lean) | `ZLattice.Sublattice.existsUnique_of_index_mul_coprime` (Theorem 2.1), `Matrix.hnfSetEquivPiDistinctPrimes` & `Matrix.snfSetEquivPiDistinctPrimes` (Theorem 2.2), `ZLattice.sublatticeCount_distinctPrimes_rat` (`(1.2)`), `ZLattice.unimodularClassCount_distinctPrimes` (`(1.3)`) |
| Section 2.3 (Corollary 2.2: CRT decomposition of invariant-factor classes) | [`InvFactorCRT.lean`](Papers/arxiv_2310_12519/InvFactorCRT.lean) | `Matrix.hnfInvFactorSetEquivPiOfPairwiseCoprime`, `ZLattice.invFactorClassEquivPiDistinctPrimes` & `ZLattice.invFactorClassCount_eq_prod_distinctPrimes` (Corollary 2.2) |
| Section 3 ($n = 2, 3$: Theorem 3.1, Corollary 3.1, Theorem 3.2) | [`SmallDim.lean`](Papers/arxiv_2310_12519/SmallDim.lean) | `Matrix.HNFSet.snfMatrix_fin_two`, `ZLattice.primePowerClassCount_partitionTupleFinTwo` & `ZLattice.uniquePrimePowerClassHalfOfEven` (Theorem 3.1), `ZLattice.sublatticeCount_eq_sum_primePowerClassCount_fin_two`, `ZLattice.invFactorClassCount_eq_prod_distinctPrimes_fin_two` (Corollary 3.1) & `ZLattice.invFactorClassCount_fin_two_ne_unindexed_prod`, `Matrix.HNFSet.det_submatrix_succAbove_fin_three` & `ZLattice.Sublattice.mem_primePowerClass_fin_three` (Theorem 3.2) |
| Section 4 (dimension descent: Lemma 4.1, Lemma 4.2, Theorem 4.1) | [`Descent.lean`](Papers/arxiv_2310_12519/Descent.lean) | `ZLattice.tailLattice`, `ZLattice.Sublattice.tailDescent`, `ZLattice.Sublattice.eq_iff_tailDescent_and_headStep_and_sub_mem` & `ZLattice.sublatticeHeadEquivSigma` (Lemma 4.2), `Matrix.IsRowHNF.minorGcdAt_eq_gcd` (Lemma 4.1), `ZLattice.Sublattice.adjoinVec`, `ZLattice.Sublattice.mem_primePowerClass_iff_of_tail_adjoin` & `ZLattice.Sublattice.mem_primePowerClass_iff_exists_tail_adjoin` (Theorem 4.1, `(4.1)`–`(4.2)`) |
| Section 4 (recursive formula: `(4.3)`–`(4.5)`, Theorem 4.2) | [`Recurrence.lean`](Papers/arxiv_2310_12519/Recurrence.lean) | `Matrix.augDiagMatrix`, `ZLattice.padicDelta`, `ZLattice.etaVal`, `Matrix.minorGcdAt_augDiagMatrix`, `ZLattice.etaCutoff`, `ZLattice.admissibleAlpha`, `ZLattice.admissibleAlpha_iff_prefix_sum` (`(4.3)`), `ZLattice.deltaSet`, `ZLattice.tauCount` (`(4.4)`), `ZLattice.intPrimePowerClassCount_succ` & `ZLattice.primePowerClassCount_eq_sum_descent` (Theorem 4.2, `(4.5)`) |
| Section 4 (uniform polynomiality: Corollary 4.1 & `(4.3)` boundary counterexample) | [`Polynomiality.lean`](Papers/arxiv_2310_12519/Polynomiality.lean) | `ZLattice.tauPoly`, `ZLattice.primePowerClassPoly`, `ZLattice.eval_primePowerClassPoly`, `ZLattice.exists_int_poly_primePowerClassCount` (Corollary 4.1), `ZLattice.literalAdmissibleAlpha`, `ZLattice.literalDeltaSet`, `ZLattice.primePowerClassCount_fin_two_ne_literal_four_three` |
| Section 5 & Eq. `(1.4)` (co-cyclic sublattices: Theorem 5.1, Theorem 5.2, Corollary 5.1, Corollary 5.2, prime-power dominance, Nguyen–Shparlinski asymptotic) | [`Cocyclic.lean`](Papers/arxiv_2310_12519/Cocyclic.lean) | `ZLattice.Sublattice.isCocyclic_iff_invariantFactor_eq` & `ZLattice.Sublattice.unimodularEquiv_of_isCocyclic` (Theorem 5.1), `ZLattice.invFactorClassCount_cocyclicInvFactor_prime_pow` & `ZLattice.invFactorClassCount_cocyclicInvFactor_prime_pow_rat` (Theorem 5.2), `ZLattice.invFactorClassCount_cocyclicInvFactor_distinctPrimes_squarefree_rat` & `ZLattice.unimodularClassCount_eq_one_of_squarefree` (Corollary 5.1 & remark), `ZLattice.invFactorClassCount_cocyclicInvFactor_eq_div_radical_mul_sigma` (Corollary 5.2), `ZLattice.tendsto_invFactorClassCount_cocyclic_div_sublatticeCount`, `ZLattice.isBigO_cocyclicSublatticeCountLe_sub` (`(1.4)`) |
