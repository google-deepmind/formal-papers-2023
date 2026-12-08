# Extremal Growth of Multiple Toeplitz Operators and Applications to Numerical Stability of Approximation Schemes

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record mathematical discrepancies identified in the compiled LaTeX source of Yash Rastogi, *Extremal Growth of Multiple Toeplitz Operators and Applications to Numerical Stability of Approximation Schemes* (`arXiv:2309.01759v3`, `sn-article.tex`), together with their formalized counterexamples and repairs.

### 1. Section 4.3, Lemma 4.1 (Resolvent Conjugation Commutator Argument)

- **Source location**: `sn-article.tex`, Section 4.3, Lemma 4.1 (lines 411–413).
- **Statement in source**: For bounded operators $B$ and $S$,
  $$(\lambda I - S^{-1}BS)^{-1} = (\lambda I - B)^{-1} + S^{-1}[(\lambda I - S)^{-1}, S].$$
- **Note**: Because $[(\lambda I - S)^{-1}, S] = 0$, the printed right-hand side collapses to $(\lambda I - B)^{-1}$, whereas the true identity (used in the fourth line of Lemma 4.1's proof and in Lemma 4.2) has $(\lambda I - B)^{-1}$ inside the commutator:
  $$(\lambda I - S^{-1}BS)^{-1} = (\lambda I - B)^{-1} + S^{-1}[(\lambda I - B)^{-1}, S].$$
- **Counterexample and formalization**:
  - `not_resolvent_conj_eq_printed_lemma4_1` in [BackwardShiftFamily.lean](Papers/arxiv_2309_01759/BackwardShiftFamily.lean) exhibits the failure on $\mathbb{C}^2$ with $B = \operatorname{diag}(1, 0)$, $S = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$, and $\lambda = 2$.
  - `resolvent_conj_eq_add_commutator` in [BackwardShiftFamily.lean](Papers/arxiv_2309_01759/BackwardShiftFamily.lean) proves the corrected identity in any Banach algebra.

### 2. Sections 4.2 & 4.4, Propositions 4.4 & 4.7 (Contraction Claim in Proofs)

- **Source location**: `sn-article.tex`, Section 4.2, Proposition 4.4 proof (line 401), and Section 4.4, Proposition 4.7 proof (line 471).
- **Statement in source**: Both proofs deduce $1 \le M(A)$ and $1 \le P(A)$ from the assertion that $A = T_{1+\beta z}^{-1} T_{\overline{z}} T_{1+\beta z}$ is a contraction.
- **Note**: For $0 < |\beta| < 1$, $A$ is not a contraction; in fact $\lVert A \rVert > 1$ (since $M(A) = \sup_{n \ge 0} \lVert A^n \rVert$ grows like $|\beta| / \sqrt{1 - |\beta|^2}$ as $|\beta| \to 1^-$). Nevertheless, both conclusions $1 \le M(A)$ and $1 \le P(A)$ hold unconditionally for every bounded operator with $\sigma(A) \subseteq \overline{\mathbf{D}}$ because $\lVert A^0 \rVert = \lVert I \rVert = 1$ and $\operatorname{dist}(\lambda, \sigma(A))\,\lVert (\lambda I - A)^{-1} \rVert \ge 1$.
- **Counterexample and formalization**:
  - `one_lt_norm_conjShiftOp` in [Defs.lean](Papers/arxiv_2309_01759/Defs.lean) proves $1 < \lVert \text{conjShiftOp}\,\beta \rVert$ for $0 < \lVert \beta \rVert < 1$.
  - `one_le_powerBound` ([Defs.lean](Papers/arxiv_2309_01759/Defs.lean)), `one_le_kreissResolventBound` ([Defs.lean](Papers/arxiv_2309_01759/Defs.lean)), `one_le_powerBound_conjShiftOp` ([BackwardShiftFamily.lean](Papers/arxiv_2309_01759/BackwardShiftFamily.lean)), and `one_le_kreissResolventBound_conjShiftOp` ([BackwardShiftResolvent.lean](Papers/arxiv_2309_01759/BackwardShiftResolvent.lean)) prove the statements unconditionally.

### 3. Section 6.1, Lemma 6.1 Proof (Monomial Count in $(T_z + T_z^*)^n$)

- **Source location**: `sn-article.tex`, Section 6.1, Lemma 6.1 proof (lines 572–574).
- **Statement in source**: The proof asserts that every word in $T_z$ and $T_z^*$ reduces to $T_z^k T_{\overline{z}}^l$ or $T_z^l T_{\overline{z}}^k$ and therefore $(T_z + T_z^*)^n$ has $n + 1$ terms ($3$ terms when $n = 2$), concluding that $[(T_z + T_z^*)^n, T_z]$ has $2(n + 1)$ terms.
- **Note**: While $T_{\overline{z}} T_z = I$, the reverse product is $T_z T_{\overline{z}} = I - e_0 e_0^* \ne I$, so $T_z T_{\overline{z}}$ does not reduce to $I$. At $n = 2$, $(T_z + T_{\overline{z}})^2 = T_z^2 + T_z T_{\overline{z}} + I + T_{\overline{z}}^2$ expands into $4$ linearly independent operators on $H^2$ rather than $2 + 1 = 3$. Nonetheless, the commutator satisfies
  $$[(T_z + T_{\overline{z}})^n, T_z] = \sum_{k=0}^{n-1} (T_z + T_{\overline{z}})^k (e_0 \otimes e_0) (T_z + T_{\overline{z}})^{n-1-k}$$
  for $n \ge 1$, giving $\lVert [(T_z + T_{\overline{z}})^n, T_z] \rVert \le 2 \cdot 2^n$, which suffices for Proposition 6.2.
- **Counterexample and formalization**:
  - `not_cosineSum_sq_three_monomials` in [CosineSymbolFamily.lean](Papers/arxiv_2309_01759/CosineSymbolFamily.lean) proves that the four operators $T_z^2$, $T_z T_{\overline{z}}$, $I$, and $T_{\overline{z}}^2$ are linearly independent in $\mathcal{B}(H^2)$.
  - `lie_cosineSum_pow_coord`, `norm_lie_cosineSum_pow_coord_le`, and `powerBound_conjCosineOp_le_via_commutator` in [CosineSymbolFamily.lean](Papers/arxiv_2309_01759/CosineSymbolFamily.lean) prove the exact commutator expansion, norm bound, and Proposition 6.2.

### 4. Section 6.1, Proposition 6.4 Statement (Numerator Typo $2 - \overline{\beta}^3$ vs $2 + \overline{\beta}^2$)

- **Source location**: `sn-article.tex`, Section 6.1, Proposition 6.4 statement (lines 614–616).
- **Statement in source**:
  $$M(A) \ge \frac{\sqrt{1 - |\beta|^2}}{8} \cdot \left|\frac{2 - \overline{\beta}^3}{1 - |\beta|^2} - 2\overline{\beta} - \overline{\beta}^3\right|.$$
- **Note**: Evaluating $\langle (z^3 + 2z + \frac{z^2 + 2}{1 + \beta z}), k_{-\overline{\beta}} \rangle$ at $\omega = -\overline{\beta}$ yields
  $$(-\overline{\beta})^3 + 2(-\overline{\beta}) + \frac{(-\overline{\beta})^2 + 2}{1 - |\beta|^2} = \frac{2 + \overline{\beta}^2}{1 - |\beta|^2} - 2\overline{\beta} - \overline{\beta}^3,$$
  as derived in line 623 of Proposition 6.4's proof and stated in Theorem 3.3 (line 310); the numerator $2 - \overline{\beta}^3$ in line 615 is a typographical slip (for example, at $\beta = 1/2$, $\frac{2 - 1/8}{3/4} - 1 - 1/8 = \frac{11}{8} \ne \frac{23}{12} = \frac{2 + 1/4}{3/4} - 1 - 1/8$).
- **Formalization**:
  - `le_powerBound_conjCosineOp_second` in [CosineSymbolFamily.lean](Papers/arxiv_2309_01759/CosineSymbolFamily.lean) formalizes the sharp lower bound with numerator $2 + \overline{\beta}^2$.

## Source & Attribution

- **Title**: *Extremal Growth of Multiple Toeplitz Operators and Applications to Numerical Stability of Approximation Schemes*
- **Author(s)**: Yash Rastogi
- **Copyright**: Copyright © 2023 Yash Rastogi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.01759 (`arXiv:2309.01759v3`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This formalization covers all definitions, remarks, lemmas, propositions, theorems, and corollaries of Sections 2–7 of `arXiv:2309.01759v3` inside `namespace Papers.arxiv_2309_01759`, exported through [Papers/arxiv_2309_01759/](Papers/arxiv_2309_01759/). All theorems are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The paper investigates the quantitative relationship between the power bound
$$M(A) = \sup_{n \ge 0} \lVert A^n \rVert$$
and the Kreiss resolvent condition
$$P(A) = \sup_{|\lambda| > 1} \operatorname{dist}(\lambda, \sigma(A))\,\lVert (\lambda I - A)^{-1} \rVert$$
for two non-normal, non-contractive, non-Toeplitz families of multiple Toeplitz operators on the Hardy space $H^2(\partial\mathbf{D})$ parameterized by $\beta \in \mathbf{D}$:
- `conjShiftOp β` $= T_{1+\beta z}^{-1} T_{\overline{z}} T_{1+\beta z}$ (Theorem 3.1, Corollary 3.1, Section 4), and
- `conjCosineOp β` $= T_{1+\beta z}^{-1} T_{(z+\overline{z})/2} T_{1+\beta z}$ (Theorem 3.3, Corollary 3.2, Section 6),

as well as the general two-point spectral resolvent estimate for operators with $\sigma(A) = [-1, 1]$ (Theorem 3.2, Section 5) and applications to linear time-stepping stability (Section 7).

## Module Map

- [Defs.lean](Papers/arxiv_2309_01759/Defs.lean) — Section 2 definitions and preliminaries: `powerBound`, `IsPowerBounded`, `kreissResolventBoundOn`, `kreissResolventBound`, diagonal operator resolvent norm (`diagEuclideanOp`), universal lower bounds `1 ≤ M(A)` and `1 ≤ P(A)`, reproducing kernel Hilbert space structure (`hardySpaceRKHS`), adjoint action $T_q^* k_\omega = \overline{q(\omega)} k_\omega$, commutators, rank-one operators (`rankOneOp`), symbols (`coordSymbol`, `conjCoordSymbol`, `realPartCoordSymbol`, `linearSymbol`, `invLinearSymbol`), operator families (`conjShiftOp`, `conjCosineOp`), and proofs that neither family is Toeplitz, normal, or contractive for $0 < |\beta| < 1$.
- [KreissRansford.lean](Papers/arxiv_2309_01759/KreissRansford.lean) — Analytic tools for Section 5: contour integral representations and the El-Fallah–Ransford power-bound inequality $M(A) \le \frac{e}{2} P_S(A)^2 \#S$ for finite subsets $S \subseteq \sigma(A) \subseteq \overline{\mathbf{D}}$ (`elFallahRansford_powerBound_le`, Theorem 1.1 of El-Fallah and Ransford 2002).
- [CauchyResolvent.lean](Papers/arxiv_2309_01759/CauchyResolvent.lean) — Section 5 (Theorem 3.2 / Proposition 5.1): distance bounds between $\operatorname{dist}(\lambda, [-1, 1])$ and $\operatorname{dist}(\lambda, \{-1, 1\})$ outside $\overline{\mathbf{D}}$, proving $P_{\sigma(A)}(A) \le P_{\{-1, 1\}}(A)$ and $M(A) \le e P_{\{-1, 1\}}(A)^2 \le 2e P_{\sigma(A)}(A)^2$, i.e., $\sqrt{M(A)/(2e)} \le P(A)$ (`powerBound_le_two_mul_exp_mul_kreissResolventBound_sq`).
- [BackwardShiftFamily.lean](Papers/arxiv_2309_01759/BackwardShiftFamily.lean) — Sections 4.1, 4.2, and 4.3 (Propositions 4.1–4.5, Corollary 4.1, Lemma 4.1): similarity power-bound estimates (`powerBound_conj_le_of_norm_le_one`, `powerBound_conjShiftOp_le_ratio`), sharp commutator expansion and upper bound $M(\text{conjShiftOp}\,\beta) \le 1 + |\beta| / \sqrt{1 - |\beta|^2}$ (`powerBound_conjShiftOp_le`), lower bound $|\beta| / \sqrt{1 - |\beta|^2} \le M(\text{conjShiftOp}\,\beta)$ (`le_powerBound_conjShiftOp`), $P(A) \le M(A)$, repaired resolvent conjugation identity (`resolvent_conj_eq_add_commutator`), and finite-dimensional counterexample to the misprinted Lemma 4.1 formula (`not_resolvent_conj_eq_printed_lemma4_1`).
- [BackwardShiftResolvent.lean](Papers/arxiv_2309_01759/BackwardShiftResolvent.lean) — Sections 4.3–4.4 and Section 3 (Lemma 4.2, Propositions 4.6–4.8, Theorem 3.1, Corollary 3.1): explicit rank-one perturbation resolvent formula (`resolvent_conjShiftOp_eq`), golden-ratio extremal constant $c_0 = \sqrt{2}(\sqrt{5} - 1) / (1 + \sqrt{5})^{3/2}$ (`goldenGrowthConst`), upper and lower Kreiss resolvent bounds (`kreissResolventBound_conjShiftOp_le`, `le_kreissResolventBound_conjShiftOp`), full two-sided Theorem 3.1 (`theorem_3_1_powerBound`, `theorem_3_1_kreissResolventBound`), and $(1 - |\beta|)^{-1/2}$ asymptotic growth (`corollary_3_1_asymptotic_growth`).
- [CosineSymbolSpectrum.lean](Papers/arxiv_2309_01759/CosineSymbolSpectrum.lean) — Section 6.2 (Propositions 6.5–6.7): self-adjointness and spectrum $[-1, 1]$ of $T_{(z+\overline{z})/2}$ (`isSelfAdjoint_toeplitz_realPartCoordSymbol`, `spectrum_toeplitz_realPartCoordSymbol`), similarity invariance $\sigma(\text{conjCosineOp}\,\beta) = [-1, 1]$ (`spectrum_conjCosineOp`), Hilbert-space self-adjoint resolvent norm $\lVert (z I - T)^{-1} \rVert = \operatorname{dist}(z, \sigma(T))^{-1}$ (`norm_resolvent_eq_inv_infDist_of_isSelfAdjoint`), and two-sided resolvent bounds for $\text{conjCosineOp}\,\beta$.
- [CosineSymbolFamily.lean](Papers/arxiv_2309_01759/CosineSymbolFamily.lean) — Section 6.1 and Section 3 (Propositions 6.1–6.4, Lemma 6.1, Theorem 3.3, Corollary 3.2): similarity power bound $M(\text{conjCosineOp}\,\beta) \le (1 + |\beta|)/(1 - |\beta|)$ (`powerBound_conjCosineOp_le`), exact commutator identity $[(T_z + T_{\overline{z}})^n, T_z]$ and norm bound $2 \cdot 2^n$ (`lie_cosineSum_pow_coord`, `norm_lie_cosineSum_pow_coord_le`), counterexample witness to the 3-term counting claim at $n = 2$ (`not_cosineSum_sq_three_monomials`), alternative commutator power bound (`powerBound_conjCosineOp_le_via_commutator`), first and second lower bounds (`le_powerBound_conjCosineOp_first`, `le_powerBound_conjCosineOp_second`), non-normality (`not_isStarNormal_conjCosineOp`), Theorem 3.3 (`theorem_3_3_powerBound`, `theorem_3_3_kreissResolventBound`), and Corollary 3.2 (`corollary_3_2_asymptotic_growth`).
- [NumericalStability.lean](Papers/arxiv_2309_01759/NumericalStability.lean) — Section 7: linear time-stepping recurrence $u_{n+1} = B u_n + b_{n+1}$ (`linearStepSeq`), propagated initial-data error $v_n = u'_n - u_n = B^n v_0$ (`propagatedError`, `propagatedError_eq_pow`), sharp operator-norm bound $\lVert v_n \rVert \le \lVert B^n \rVert\,\lVert v_0 \rVert$ (`norm_propagatedError_le`, `exists_unit_perturbation_near_opNorm`), equivalence between power-boundedness $M(B) < \infty$ and uniform/pointwise stability (`isPowerBounded_iff_uniform_propagatedError`, `isPowerBounded_iff_pointwise_propagatedError_bddAbove`), and explicit stability estimates for `conjShiftOp β` and `conjCosineOp β`.
