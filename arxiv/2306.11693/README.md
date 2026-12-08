# Structure of Deformed $w_{1+\infty}$ Symmetry and Topological Generalization in Celestial CFT

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Pavel Drozdov and Taro Kimura, *Structure of deformed $w_{1+\infty}$ symmetry and topological generalization in Celestial CFT* (`arXiv:2306.11693v2`).

## Source & Attribution

- **Title**: *Structure of deformed $w_{1+\infty}$ symmetry and topological generalization in Celestial CFT*
- **Author(s)**: Pavel Drozdov, Taro Kimura
- **Copyright**: Copyright © 2023 Pavel Drozdov, Taro Kimura (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.11693 (`arXiv:2306.11693v2`); DOI: https://doi.org/10.1016/j.physletb.2023.138272; Phys. Lett. B 847 (2023), p. 138272
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers.arxiv_2306_11693` and its supporting `PaperLib` module (`PaperLib.Algebra.LieSuperalgebra.Homological`) are proved in Lean under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

The formalization covers all definitions, algebraic and contour-integral derivations, and theorems across Sections 2, 3, and 4 of `arXiv:2306.11693v2`:

- **Section 2 (Soft current OPEs in CCFT)**: Conformal dimensions $(h, \bar h) = ((k+s)/2, (k-s)/2)$ (`conformalWeightH`, `conformalWeightHBar`), soft-current residue limits (`softCurrentAt`, `HasSoftCurrentPole`, `hasSoftCurrentPole_nonempty`), MHV antiholomorphic Laurent mode expansions (`mhvModeExpansion`), 2D contour commutator definitions (`twoDCommutatorZero`, `twoDCommutatorZeroOuterZBar`, `twoDCommutatorRadial`), and direct 2D contour derivations of the gravitational and gauge-theory soft-current commutators (`softCurrentOPESingular`, `twoDCommutatorZero_softCurrentOPESingular_add_regular`, `twoDCommutatorZeroOuterZBar_softCurrentOPESingular_add_regular`, Proposition 2.3).
- **Section 3 ($\widetilde{W}_{1+\infty}$ algebra and its singular OPE)**: Light-transform conformal-weight shift and Euler–Beta factorial integral (`lightTransformBetaIntegral_eq`, `gamma_mul_lightTransformBetaIntegral`, `lightTransformNegRay_zpow_eq`, `gamma_mul_lightTransformNegRay_zpow_eq`), factorial mode normalization to $\widetilde{W}_{1+\infty}$ for both integer and half-integer spins (Definition 3.1 and Proposition 3.2, `wModeNormalized_commutator_eq_structureN`, `wModeNormalized_commutator_eq_structureN_general`, `wModeNormalizedHalf_commutator_eq_structureN_halfInt`), the structure polynomial $N(q_1, q_2, m, n, p)$ and its Pope–Romans–Shen rewriting (Lemma 3.3), the symbol polynomial $M(q_1, q_2, m, n, p)$ and mixed antiholomorphic differential operator `symbolMDiffOp`, and the singular $\widetilde{W}_{1+\infty}$ OPE (Theorem 3.4) proved in both the origin-centered contour regime ($m + q_1 \le 0$) and the radial-ordered contour regime around $\bar w$ (valid uniformly for all integer and half-integer weights with $m + q_1 \in \mathbb{Z}$, including the MHV wedge $|m| \le q_1 - 1$).
- **Section 4 ($\mathcal{N}=2$ supersymmetric extension and topological twist)**: $\mathbb{Z}/2\mathbb{Z}$ superalgebra parity structure (`N2Sector`, `n2BracketCompatible_structure`), fermionic singular OPEs and 2D contour anticommutators (Corollary 4.1), chiral free-ghost Wick-contraction calculus (`ghostWickTripleCoeff`, `ghostWickDoubleCB_Coeff`, `ghostWickDoubleCDB_Coeff`), positive $w_{1+\infty}$ ghost-bilinear closure (`wInftyGhostBilinear_ope_closure`), complete $p \in \{0, 1\}$ pole matching of Eq. (4.3) (Corollary 4.1) with Eq. (4.12) and mode anticommutators (Eq. (4.13)), contour extraction of the BRST charge $Q = G^{3/2+}_{-1/2}$ (Theorem 4.2), BRST-exact topological generators $\hat V^q = \{Q, G^{q-}\}$ and $(2 - p)_p$ truncation (Theorem 4.3), exact BRST super-Jacobi identities (`topologicalModeGen_bracket_eq_brst`), ratio equivalence and non-vacuity of the Mago–Ren–Srikumar–Volovich Jacobi coupling relations (Eq. (4.25)), a concrete infinite-dimensional $w_\infty$ Lie algebra (`WInftyAlgebra`) and topological $w_\infty$ `LieSuperalgebra ℂ` realization (`topologicalWInftySuperalgebra_relations`), and the $\lambda \to 0$ contraction limit to $w_\infty$ (`rescaling_exponent_identity`, `rescaledTopologicalStructureConst_tendsto_zero_of_two_le`, `wInftyContractionCoeff_eq_neg_half_structureN_one`).

## Formalization Notes

The following mathematical discrepancies between compiled formulas in `arXiv:2306.11693v2` and exact complex-analytic / algebraic identities were verified under standard Lean axioms via explicit counterexamples alongside sharp repairs proving all downstream results in full:

1. **Contour ordering and overall sign in Theorem 3.4 (Eqs. (3.11)–(3.12))**:
   Evaluating the inner $\bar z$ contour integral around $0$ with $0 < \varepsilon_1 < |\bar w| = \varepsilon_2$ (`Papers.arxiv_2306_11693.twoDCommutatorZero`) yields the descending Pochhammer residue only when $k_1 := m + q_1 \le 0$. When $k_1 \ge 1$—which includes the entire MHV wedge $|m| \le q_1 - 1$ whenever $q_1 \ge 1$—the integrand $\bar z^{k_1 - 1} (\bar z - \bar w)^{-p + j - 1}$ is holomorphic on $\overline{B}(0, \varepsilon_1)$ and the origin-centered integral vanishes identically (`Papers.arxiv_2306_11693.twoDCommutatorZero_wOPESingular_eq_zero_of_pos`). Conversely, taking radial-ordered contours around $\bar w$ (`Papers.arxiv_2306_11693.twoDCommutatorRadial`) evaluates uniformly for all $k_1 \in \mathbb{Z}$ to $+\sum_p \frac{\kappa_p}{2} N(q_1, q_2, m, n, p)\, \widetilde{W}_{m+n}$, differing by an overall minus sign from Eq. (3.5) in Proposition 3.2.
   - *Counterexample*: `Papers.arxiv_2306_11693.wOPESingular_zeroContour_wedge_counterexample` (at $q_1 = q_2 = 1$, $m = n = 0$, $p = 0$).
   - *Repairs*: `Papers.arxiv_2306_11693.twoDCommutatorZero_wOPESingular_add_regular` ($m + q_1 \le 0$) and `Papers.arxiv_2306_11693.twoDCommutatorRadial_neg_wOPESingular_add_regular` (uniform for all $m + q_1 \in \mathbb{Z}$ with negated singular OPE kernel).

2. **Relative $(-1)^p$ sign between $M$ and $N$ in Eq. (3.9)**:
   Eq. (3.8) in Lemma 3.3 expands $N(q_1, q_2, m, n, p)$ with $(-1)^{p - x}$, whereas Eq. (3.9) defines $M(q_1, q_2, m, n, p)$ with $(-1)^{-x} = (-1)^x$. Hence the homogeneous total-degree-$p$ component of $N(q_1, q_2, m, n, p)$ in $(m, n)$ is $(-1)^p M(q_1, q_2, m, n, p)$ rather than $+M(q_1, q_2, m, n, p)$.
   - *Counterexample*: `Papers.arxiv_2306_11693.symbolM_ne_coeff_structureN_counterexample` ($p = 1, q_1 = q_2 = 2, m = 1, n = 0$: $M = 2 \neq -2$).
   - *Repair*: `Papers.arxiv_2306_11693.symbolM_eq_neg_one_pow_mul_coeff_structureN`.

3. **Free-ghost bilinear weights in Eqs. (4.5)–(4.7) and Eqs. (4.9)–(4.10)**:
   With the printed weights $\alpha(q, k) = q + 2$ and $\beta(q, k) = k + 1$ in Eqs. (4.5)–(4.6) (and the duplicated index $\alpha_{0,1}^{q,k}$ in Eqs. (4.9)–(4.10)), the free-ghost Wick contraction produces a non-vanishing $(\bar z - \bar w)^{-3}$ triple pole $2(q_1 - q_2)(m + 1)$ and fails to close onto the $w_{1+\infty}$ OPE in Eq. (4.7). For triple-pole cancellation and full $w_{1+\infty}$ closure, $\beta(q, k)$ is $q$-independent and $\alpha(q, k)$ depends only on $q + k$, specifically $\alpha(q, k) = q + k + c$ and $\beta(q, k) = k + c$.
   - *Counterexample*: `Papers.arxiv_2306_11693.printedGhostBilinear_triplePole_ne_zero_counterexample` (triple pole $-2 \neq 0$ at $(2, 3, 0)$ and double-pole coefficient $24 \neq -8$ at $(2, 2, 0)$).
   - *Repairs*: `Papers.arxiv_2306_11693.ghostWickTripleCoeff_eq_zero_of_symm` and `Papers.arxiv_2306_11693.wInftyGhostBilinear_ope_closure`.

4. **Structure constant $\tilde B_{q_1, q_2}^{1, 0}$ in Eq. (4.14b) and missing $(z - w)^{-1}$ factor in Eq. (4.12)**:
   Restoring the implicit $(z - w)^{-1}$ factor in Eq. (4.12) and matching the $p \in \{0, 1\}$ poles of Eq. (4.3) in Corollary 4.1 requires $(q_2 - 1)\tilde B_{q_1, q_2}^{1, 0} + (q_1 - 1)\tilde B_{q_1, q_2}^{1, 1} = -2(q_1 + q_2 - 2)$ with $\tilde B_{q_1, q_2}^{1, 1} = -2$, uniquely fixing $\tilde B_{q_1, q_2}^{1, 0} = -2$ for $q_2 \neq 1$, whereas Eq. (4.14b) prints $-2(2q_1 + q_2 - 3)/(q_2 - 1)$.
   - *Counterexample*: `Papers.arxiv_2306_11693.fermionicOPESingularTerm_one_erratum_counterexample` (at $q_1 = q_2 = 2$: $-8 \neq -4$).
   - *Repairs*: `Papers.arxiv_2306_11693.fermionicOPESingularTerm_one_match_iff` and `Papers.arxiv_2306_11693.fermionicOPESingular_zero_one_match_iff`.

5. **Pochhammer truncation in Theorem 4.3 (Eqs. (4.18) and (4.22)) and BRST super-Jacobi sign in Eq. (4.24)**:
   - Evaluating the $x = p$ residue of Eq. (4.20) retains $(2 - p)_p$, which equals $1$ for $p \in \{0, 1\}$ and vanishes identically for all $p \ge 2$ (`Papers.arxiv_2306_11693.ascPoch_two_sub_self_of_two_le`), truncating Eqs. (4.18) and (4.22) in Theorem 4.3 to $p \le 1$.
   - In Eq. (4.24), swapping $G^{q_1 -}_{m+1/2}$ and $G^{q_2 -}_{n+1/2}$ inside the graded Jacobi expansion introduces an overall minus sign: $[[Q, x], [Q, y]] = [Q, [[Q, x], y]] = -[Q, [y, [Q, x]]]$.
   - *Counterexamples*: `Papers.arxiv_2306_11693.topologicalGeneratorTerm_two_counterexample` ($p = 2$ discrepancy) and `Papers.arxiv_2306_11693.brstSuperJacobi_sign_counterexample` (sign mismatch on $\mathfrak{sl}_2(\mathbb{Q})$).
   - *Repairs*: `Papers.arxiv_2306_11693.topologicalGenerator_add_regular_eq`, `Papers.arxiv_2306_11693.topologicalGeneratorSum_truncates_at_one`, and `Papers.arxiv_2306_11693.topologicalModeGen_bracket_eq_brst`.

## Module Map

- `Papers/arxiv_2306_11693/`: Top-level export barrel for `Papers.arxiv_2306_11693`.
- `Papers/arxiv_2306_11693/PochhammerStructure.lean`: Polymorphic Pochhammer identities, `structureN`, `structureNAlt`, `symbolM`, and soft-current binomial-to-Pochhammer bridges (Proposition 2.3, Proposition 3.2, Lemma 3.3).
- `Papers/arxiv_2306_11693/CelestialContours.lean`: Conformal weights, soft-current limits, normalized Cauchy circle integrals, 2D contour commutators, iterated derivative identities, and the Euler–Beta light-transform integral and substitution (Sections 2, 3.1, 3.2, 4.2).
- `Papers/arxiv_2306_11693/OPEContourKernel.lean`: Shared mixed-derivative Leibniz engine, smooth Laurent differentiation, single-mode contour residues, and parametric Fubini vanishing for regular OPE remainders.
- `Papers/arxiv_2306_11693/SoftCurrentAlgebra.lean`: Celestial soft-current singular OPE, 2D contour derivation of gravitational and gauge-theory soft-current commutators (Proposition 2.3), and integer/half-integer factorial mode normalization to $\widetilde{W}_{1+\infty}$ (Proposition 3.2).
- `Papers/arxiv_2306_11693/DeformedWOPE.lean`: Mixed symbol differential operator `symbolMDiffOp`, singular $\widetilde{W}_{1+\infty}$ OPE `wOPESingular`, 2D contour commutator derivations across both contour regimes (integer and half-integer weights), $p = 1$ specialization, and MHV-wedge contour counterexample (Theorem 3.4).
- `Papers/arxiv_2306_11693/SuperWExtension.lean`: $\mathcal{N}=2$ superalgebra parity grading, fermionic singular OPE, and 2D contour anticommutators across both contour regimes (Section 4.1, Corollary 4.1).
- `Papers/arxiv_2306_11693/GhostRealization.lean`: Free-ghost Wick-contraction calculus, exact $w_{1+\infty}$ bilinear closure, counterexample to printed weights in Eqs. (4.5)–(4.7), complete $p \in \{0, 1\}$ pole matching against Eq. (4.12), mode anticommutators (Eq. (4.13)), and sharp equivalence for Eqs. (4.14a)–(4.14d).
- `Papers/arxiv_2306_11693/TopologicalW.lean`: BRST charge extraction (Theorem 4.2), topological generators $\hat V^q$ and $(2 - p)_p$ truncation (Theorem 4.3), BRST super-Jacobi identities and $\mathfrak{sl}_2(\mathbb{Q})$ sign counterexample, Jacobi coupling ratio equivalence (Eq. (4.25)), concrete $w_\infty$ and topological $w_\infty$ `LieSuperalgebra ℂ` realization (Eqs. (4.27a)–(4.27c), Eq. (4.30)), and the $w_\infty$ contraction limit (Eqs. (4.28)–(4.29b)).
