# Multivariate Hahn Polynomials and Difference Equations (`arXiv:2305.09170v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Ryu Sasaki, *"Multivariate Hahn polynomials and difference equations"*
(`arXiv:2305.09170v3`), contained inside `namespace Papers.arxiv_2305_09170`.

## Formalization Notes

All items below refer to the compiled LaTeX source `main.tex`
of Ryu Sasaki, *"Multivariate Hahn polynomials and difference equations"*, `arXiv:2305.09170v3`.

### 1. Sign in the univariate Hahn forward-shift formula (Section 3.1, eq. (3.9))

- **Source statement (`arXiv:2305.09170v3`, eq. (3.9))**:
  $$H_m(x; a, b, N) - H_m(x - 1; a, b, N) = \frac{m(m + a + b - 1)}{a N} H_{m-1}(x; a + 1, b + 1, N - 1).$$
- **Note**: The backward difference $H_m(x) - H_m(x - 1)$ has the opposite sign; the
  forward shift operator in eq. (3.3) is $1 - e^{\partial}$, which sends $H_m(x)$ to
  $H_m(x) - H_m(x + 1)$.
- **Lean counterexample**: `Papers.arxiv_2305_09170.hahnPoly_forward_shift_paper_disproof`
  (`Papers/arxiv_2305_09170/UnivariateHahn.lean`) evaluates `(a, b, N, m, x) = (1, 1, 3, 1, 1)`,
  where the printed LHS equals `-2/3` while the RHS equals `2/3`.
- **Formalized statement**: `Papers.arxiv_2305_09170.hahnPoly_forward_shift` and
  `eval_hahnPoly_sub_eval_add_one` prove
  $$H_m(x; a, b, N) - H_m(x + 1; a, b, N) = \frac{m(m + a + b - 1)}{a N} H_{m-1}(x; a + 1, b + 1, N - 1).$$

### 2. Sign of the `N`-slot in the Genest–Vinet `${}_3F_2(1)$` formula (Section 3.4, Remark 3.5, eq. (3.27))

- **Source statement (`arXiv:2305.09170v3`, eq. (3.27))**:
  $$(a_i)_m (-x_i - x_{>i})_m H_m(x_i; a_i, a_{>i}, -x_i - x_{>i}).$$
- **Note**: Because $H_m(x; a, b, N)$ already places $-N$ in its lower hypergeometric
  parameter (eq. (3.1)), substituting $N = -x_i - x_{>i}$ flips $-N$ to
  $+x_i + x_{>i}$; the matching specialization is $N = x_i + x_{>i}$ (giving $-N = -x_i - x_{>i}$).
- **Lean counterexample**:
  `Papers.arxiv_2305_09170.hahnTypeTwoBivPoly_anotherHahn_neg_slot_disproof`
  (`Papers/arxiv_2305_09170/BivariateSpectral.lean`) verifies that at `(m, x, y, α, β) = (1, 2, 1, 1, 1)`,
  $\mathcal{P}_1^{(i)}(2, 1; 1, 1) = -1$, whereas $(1)_1 (-3)_1 H_1(2; 1, 1, -3) = -7$.
- **Formalized statement**: `Papers.arxiv_2305_09170.eval_hahnTypeTwoBivPoly_eq_terminatingGeneralized`
  proves
  $$\mathcal{P}_m^{(i)}(x, y; \alpha, \beta) = (\alpha)_m (-x - y)_m \, {}_3F_2\left(\begin{matrix}-m,\, m + \alpha + \beta - 1,\, -x \\ \alpha,\, -x - y\end{matrix} \;\middle|\; 1\right).$$

### 3. Non-vanishing of `\widetilde{\mathcal{H}}_j \mathcal{R}^{(i)}` and `\widetilde{\mathcal{H}}_{Kj} \mathcal{R}_K^{(i)}` for `j > i` (Sections 4–5, Theorem 4.4, eq. (4.16), and Section 5, eq. (5.17))

- **Source statements (`arXiv:2305.09170v3`, eqs. (4.16) and (5.17))**:
  $$\widetilde{\mathcal{H}}_j \mathcal{R}^{(i)}(\mathbf{x}; \mathbf{a}) = 0, \quad j > i, \qquad \widetilde{\mathcal{H}}_{Kj} \mathcal{R}_K^{(i)}(\mathbf{x}; \mathbf{a}) = 0 \iff \widetilde{\mathcal{H}}_{Kj} \mathcal{R}_K^{(i)}(\mathbf{x}; \mathbf{a}) = \mathcal{R}_K^{(i)}(\mathbf{x}; \mathbf{a}) \widetilde{\mathcal{H}}_{Kj}, \quad j > i.$$
- **Note**: Unlike a single type-two factor $\mathcal{P}_{m_i}^{(i)}$ or
  $\mathcal{P}_{Km_i}^{(i)}$ (which depends only on $x_i, \ldots, x_n$ and is annihilated by
  $\widetilde{\mathcal{H}}_j$ and $\widetilde{\mathcal{H}}_{Kj}$ for $j > i$), the hierarchical
  products $\mathcal{R}^{(i)} = \prod_{k=i}^{n-1} \mathcal{P}_{m_k}^{(k)}$ and
  $\mathcal{R}_K^{(i)} = \prod_{k=i}^{n-1} \mathcal{P}_{Km_k}^{(k)}$ contain factors for all
  $k \ge i$, including $k \ge j$. Consequently, $\widetilde{\mathcal{H}}_j$ and
  $\widetilde{\mathcal{H}}_{Kj}$ annihilate the lower factors $k < j$ and act on the remaining
  tail product with eigenvalues
  $\bigl(\sum_{k=j}^{n-1} m_k\bigr)\bigl(\sum_{k=j}^{n-1} m_k + \sum_{l=j}^n a_l - 1\bigr)$ and
  $\bigl(\sum_{k=j}^{n-1} m_k\bigr)\bigl(\sum_{l=j}^n a_l\bigr)$ respectively (so multiplication by
  $\mathcal{R}_K^{(i)}$ also does not commute with $\widetilde{\mathcal{H}}_{Kj}$ when the tail sum
  is nonzero, as seen on $1$).
- **Lean counterexamples**:
  `Papers.arxiv_2305_09170.hahnMinorDiffOp_hahnTypeTwoProd_paper_disproof`
  (`Papers/arxiv_2305_09170/GeneralEigenpoly.lean`) and
  `Papers.arxiv_2305_09170.krawtchoukMinorDiffOp_krawtchoukTypeTwoProd_paper_disproof`
  (`Papers/arxiv_2305_09170/MultivariateKrawtchouk.lean`) exhibit `n = 3`, `a = ![1, 1, 1]`,
  `m = ![0, 0, 1]`, `r = 0` ($i = 1$), and `s = 1` ($j = 2 > i$), where
  $\widetilde{\mathcal{H}}_2 \mathcal{R}^{(1)} = 2 \mathcal{R}^{(1)} \neq 0$ and
  $\widetilde{\mathcal{H}}_{K2} \mathcal{R}_K^{(1)} = 2 \mathcal{R}_K^{(1)} \neq 0$.
- **Amended theorems**: `Papers.arxiv_2305_09170.hahnMinorDiffOp_hahnTypeTwoProd_of_le_op` and
  `Papers.arxiv_2305_09170.krawtchoukMinorDiffOp_krawtchoukTypeTwoProd_of_le_op` prove that for
  $s \ge r$,
  $$\widetilde{\mathcal{H}}_s \mathcal{R}^{(r)}(\mathbf{x}; \mathbf{a}) = \Bigl(\sum_{k=s}^{n-1} m_k\Bigr)\Bigl(\sum_{k=s}^{n-1} m_k + \sum_{l=s}^n a_l - 1\Bigr)\mathcal{R}^{(r)}(\mathbf{x}; \mathbf{a}), \qquad \widetilde{\mathcal{H}}_{Ks} \mathcal{R}_K^{(r)}(\mathbf{x}; \mathbf{a}) = \Bigl(\sum_{k=s}^{n-1} m_k\Bigr)\Bigl(\sum_{l=s}^n a_l\Bigr)\mathcal{R}_K^{(r)}(\mathbf{x}; \mathbf{a}).$$

### 4. Degree sum in the `\widetilde{\mathcal{H}}_i` eigenvalue of `\mathcal{P}_{\mathbf{m}}` (Section 4, Theorem 4.1, eq. (4.4))

- **Source statement (`arXiv:2305.09170v3`, eq. (4.4))**:
  $$\widetilde{\mathcal{H}}_i \mathcal{P}_{\mathbf{m}}(\mathbf{x}; \mathbf{a}, b, N) = |m|\Bigl(|m| + \sum_{j=i}^n a_j - 1\Bigr)\mathcal{P}_{\mathbf{m}}(\mathbf{x}; \mathbf{a}, b, N), \quad i = 1, \ldots, n - 1.$$
- **Note**: In $\mathcal{P}_{\mathbf{m}} = \mathcal{R}^{(1)} H_{m_0}(|x| - \sum_{j=1}^{n-1} m_j; \dots)$,
  the radial factor $H_{m_0}$ depends only on $|x|$, which is invariant under every exchange
  shift $e^{-\partial_j + \partial_k}$ and hence annihilated by $\widetilde{\mathcal{H}}_i$
  ($i \ge 1$). Likewise, $\widetilde{\mathcal{H}}_i$ annihilates the type-two factors for
  $1 \le k < i$. The true eigenvalue of $\widetilde{\mathcal{H}}_i$ depends only on the tail
  degree sum $M_i = \sum_{k=i}^{n-1} m_k$, not $|m| = m_0 + \sum_{k=1}^{n-1} m_k$ (which also
  ensures that the joint spectrum $(\mathcal{E}_T(\mathbf{m}), \mathcal{E}_1(\mathbf{m}), \ldots, \mathcal{E}_{n-1}(\mathbf{m}))$
  separates all multi-indices $\mathbf{m} \in \mathcal{X}$).
- **Lean counterexample**: `Papers.arxiv_2305_09170.hahnMinorDiffOp_multivariateHahnPoly_paper_disproof`
  (`Papers/arxiv_2305_09170/GeneralEigenpoly.lean`) exhibits `n = 2`, `a = ![1, 1]`, `b = 1`,
  `N = 2`, `m = ![1, 0]` ($|m| = 1, m_1 = 0$), where $\widetilde{\mathcal{H}}_1 \mathcal{P}_{\mathbf{m}} = 0$
  whereas $|m|(|m| + a_1 + a_2 - 1) = 2$.
- **Formalized statement**: `Papers.arxiv_2305_09170.hahnMinorDiffOp_multivariateHahnPoly` proves
  $$\widetilde{\mathcal{H}}_i \mathcal{P}_{\mathbf{m}}(\mathbf{x}; \mathbf{a}, b, N) = \Bigl(\sum_{k=i}^{n-1} m_k\Bigr)\Bigl(\sum_{k=i}^{n-1} m_k + \sum_{j=i}^n a_j - 1\Bigr)\mathcal{P}_{\mathbf{m}}(\mathbf{x}; \mathbf{a}, b, N).$$

### 5. Degree sum in `\widetilde{\mathcal{H}}_{Ki} \mathcal{P}_{K\mathbf{m}}` and `\widetilde{\mathcal{H}}_{Mi} \mathcal{P}_{M\mathbf{m}}` (Sections 5–6, Theorem 5.1, eq. (5.23), and Theorem 6.1)

- **Source statements (`arXiv:2305.09170v3`, Theorem 5.1, eq. (5.23), and Theorem 6.1)**:
  $$\widetilde{\mathcal{H}}_{Ki} \mathcal{P}_{K\mathbf{m}}(\mathbf{x}; \mathbf{a}, N) = |m|\Bigl(\sum_{j=i}^n a_j\Bigr)\mathcal{P}_{K\mathbf{m}}(\mathbf{x}; \mathbf{a}, N), \qquad \widetilde{\mathcal{H}}_{Mi} \mathcal{P}_{M\mathbf{m}}(\mathbf{x}; \mathbf{a}, \beta) = -|m|\Bigl(\sum_{j=i}^n a_j\Bigr)\mathcal{P}_{M\mathbf{m}}(\mathbf{x}; \mathbf{a}, \beta).$$
- **Note**: For the same reason as in Item 4, the radial single-variable Krawtchouk/Meixner
  factor of degree $m_0$ and the lower type-two factors $k < i$ are annihilated by
  $\widetilde{\mathcal{H}}_{Ki}$ and $\widetilde{\mathcal{H}}_{Mi} = -\widetilde{\mathcal{H}}_{Ki}$,
  so $|m|$ should be the tail sum $\sum_{k=i}^{n-1} m_k$. (In addition, the explicit expansion
  in Theorem 5.1, eq. (5.21), and the corresponding expansion in Theorem 6.1 write $m - k$ in the
  Pochhammer subscript inside the $i$-th factor in place of $m_i - k$.)
- **Lean counterexamples**:
  `Papers.arxiv_2305_09170.krawtchoukMinorDiffOp_multivariateKrawtchoukPoly_paper_disproof`
  (`Papers/arxiv_2305_09170/MultivariateKrawtchouk.lean`) and
  `Papers.arxiv_2305_09170.meixnerMinorDiffOp_multivariateMeixnerPoly_paper_disproof`
  (`Papers/arxiv_2305_09170/MultivariateMeixner.lean`) exhibit `n = 2`, `a = ![1, 1]`, `m = ![1, 0]`,
  where $\widetilde{\mathcal{H}}_{K1} \mathcal{P}_{K\mathbf{m}} = 0$ and
  $\widetilde{\mathcal{H}}_{M1} \mathcal{P}_{M\mathbf{m}} = 0$ while the printed eigenvalues equal
  $2$ and $-2$.
- **Amended theorems**: `Papers.arxiv_2305_09170.krawtchoukMinorDiffOp_multivariateKrawtchoukPoly`
  and `Papers.arxiv_2305_09170.meixnerMinorDiffOp_multivariateMeixnerPoly` prove the exact
  eigenvalues $\bigl(\sum_{k=i}^{n-1} m_k\bigr)\bigl(\sum_{j=i}^n a_j\bigr)$ and
  $-\bigl(\sum_{k=i}^{n-1} m_k\bigr)\bigl(\sum_{j=i}^n a_j\bigr)$.

### 6. Overall sign `(-1)^m` in the `t \to +\infty` Krawtchouk/Meixner type-two limit (Section 5, eq. (5.6))

- **Source statement (`arXiv:2305.09170v3`, Section 5, eq. (5.6))**:
  $$\mathcal{P}_{Km}^{(i)}(x_i, x_{>i}; a_i, a_{>i}) = \sum_{k=0}^m (-1)^k \binom{m}{k}\left(\frac{a_{>i}}{a_i}\right)^k (-x_i)_k (-x_{>i})_{m-k},$$
  described in Section 5 as obtained by dividing $\mathcal{P}_m^{(i)}(x; \lambda)$ by $(a_i)_m$,
  sending $a_j \to a_j t$, $t \to \infty$, and reindexing $k \mapsto m - k$.
- **Note**: Under $k \mapsto m - k$, $(-1)^{m-k} = (-1)^m (-1)^k$, so the limit of
  $\mathcal{P}_m^{(i)}(x_i, x_{>i}; a_i t, a_{>i} t) / (a_i t)_m$ as $t \to +\infty$ carries an
  overall factor of $(-1)^m$ relative to the definition in eq. (5.6) (for instance, at $m = 1$,
  $\mathcal{P}_1^{(i)} / (a_i t) = x_{>i} - (a_{>i}/a_i) x_i = -\mathcal{P}_{K1}^{(i)}$).
- **Lean theorem**:
  `Papers.arxiv_2305_09170.tendsto_eval_hahnTypeTwoBivPoly_div_ascPochhammer_eq_krawtchouk`
  (`Papers/arxiv_2305_09170/BivariateKrawtchouk.lean`) proves
  $$\lim_{t \to +\infty} \frac{\mathcal{P}_m^{(i)}(x, y; \alpha t, \beta t)}{(\alpha t)_m} = (-1)^m \mathcal{P}_{Km}^{(i)}(x, y; \alpha, \beta),$$
  and `Papers.arxiv_2305_09170.tendsto_eval_multivariateHahnPoly_div_ascPochhammer_eq_krawtchouk`
  and `tendsto_eval_multivariateHahnPoly_div_ascPochhammer_eq_meixner` track the corresponding
  product sign $(-1)^{\sum_{j=1}^{n-1} m_j}$ in the multivariate limits.

## Source & Attribution

- **Title**: *Multivariate Hahn polynomials and difference equations*
- **Author(s)**: Ryu Sasaki
- **Copyright**: Copyright © 2023–2025 Ryu Sasaki (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.09170 (`arXiv:2305.09170`, compiled source `arXiv:2305.09170v3`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original author or copyright holders is implied.

## Scope

Every formalizable definition, proposition, theorem, remark, and appendix derivation in
`main.tex` (`arXiv:2305.09170v3`, Sections 2–7 and Appendices A–B)
is formalized unconditionally **under standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with zero `sorry`s and zero extra axioms.

Six minor index/sign discrepancies in printed formulas of `arXiv:2305.09170v3` are documented in
`## Formalization Notes`, accompanied by compiling Lean counterexamples and sharp repaired
theorems.

## Module Structure

| Source Section | Lean Module(s) | Key Formalized Contents |
|:--- |:--- |:--- |
| Sec. 2.1 | `Operators.lean`, `OperatorProperties.lean`, `OperatorDegreeSymm.lean` | Simplex lattice $\mathcal{X}$, polynomial spaces $V_M(\mathbf{x})$, shift automorphisms, commuting difference operators $\widetilde{\mathcal{H}}_T, \widetilde{\mathcal{H}}_0, \widetilde{\mathcal{H}}_i$, zero-modes, degree invariance, $\mathfrak{S}_n$ symmetry |
| Sec. 2.2 | `OrthogonalityMeasure.lean` | Hypergeometric multinomial distribution $W(\mathbf{x}; \mathbf{a}, b, N)$, normalization, detailed balance, ground state $\phi_0 = \sqrt{W}$, weighted symmetry of $\widetilde{\mathcal{H}}_T, \widetilde{\mathcal{H}}_i$ |
| Sec. 2.3 | `SymmetricOperators.lean` | Bidiagonal/exchange factor operators $\mathcal{A}_j, \mathcal{B}_{j,k}$, real symmetric positive semi-definite operators $\mathcal{H}_T, \mathcal{H}_i$, gauge intertwining, unique zero-mode $\phi_0$ |
| Sec. 3.1 | `UnivariateHahn.lean`, `UnivariateSpectral.lean`, `UnivariateLimits.lean` | Single-variable Hahn polynomials $H_m(x; a, b, N)$, forward/backward shift relations, difference equation, binomial orthogonality, shape invariance, Rodrigues operators, scaling limits to Krawtchouk and Meixner |
| Sec. 3.2 | `TypeOneEigenpoly.lean`, `TypeOneTwoOrthogonality.lean` | Type-one subset eigenpolynomials $H_m(x_J; a_J, \lvert a\rvert + b - a_J, N)$ for all $2^n - 1$ nonempty subsets $J$, distinct-degree orthogonality |
| Sec. 3.3–3.4, App. A–B | `BivariateTypeTwo.lean`, `BivariateSpectral.lean`, `BivariateRodrigues.lean`, `MultivariateTypeTwo.lean`, `TypeOneTwoOrthogonality.lean` | Degree-one eigenpolynomials $t_i$, bivariate and embedded multivariate type-two polynomials $\mathcal{P}_m^{(i)}$, shift/recursion identities, Genest–Vinet ${}_3F_2(1)$ form, 2D trinomial intertwining, Appendix A Rodrigues step, Appendix B telescoping & Eigenvalue Theorem |
| Sec. 4 | `GeneralEigenpoly.lean`, `GeneralOrthogonality.lean` | Adjacent product eigenrelation, hierarchical products $\mathcal{R}^{(i)}$, generalized forward/backward recursions, Main Theorem constructing the complete orthogonal eigenbasis $\{\mathcal{P}_{\mathbf{m}}\}_{\mathbf{m} \in \mathcal{X}}$ |
| Sec. 5 | `BivariateKrawtchouk.lean`, `MultivariateKrawtchoukOps.lean`, `MultivariateKrawtchouk.lean` | Multivariate Krawtchouk operators $\widetilde{\mathcal{H}}_{KT}, \widetilde{\mathcal{H}}_{Ki}$, multinomial weight $W_K$, type-one/type-two Krawtchouk polynomials, Main Theorem (K), completeness, $b \to +\infty$ limit |
| Sec. 6 | `MultivariateMeixnerOps.lean`, `MultivariateMeixner.lean` | Multivariate Meixner operators $\widetilde{\mathcal{H}}_{MT}, \widetilde{\mathcal{H}}_{Mi}$, negative multinomial weight $W_M$ on $\mathbb{N}_0^n$, type-one/type-two Meixner polynomials, Main Theorem (M), `tsum` orthogonality, completeness, $b \to +\infty$ limit |
| Umbrella | `Papers/arxiv_2305_09170/` | Re-exports all 21 formalization modules |
