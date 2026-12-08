# An Asymptotic Formula for Aldaz–Kounchev–Render Operators on the Hypercube

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ana-Maria Acu and Ioan Raşa, *"An asymptotic formula for Aldaz-Kounchev-Render operators on the hypercube"* (`arXiv:2301.01280v1`).

## Source & Attribution

- **Title**: *An asymptotic formula for Aldaz-Kounchev-Render operators on the hypercube*
- **Author(s)**: Ana-Maria Acu, Ioan Raşa
- **Copyright**: Copyright © 2023 Ana-Maria Acu, Ioan Raşa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.01280 (`arXiv:2301.01280v1`, `arXiv:2301.01280v1`, submitted 2023-01-03); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, equation, lemma, cited univariate and bivariate Bernstein / Aldaz–Kounchev–Render (AKR) Voronovskaja identity, and the main theorem of `arXiv:2301.01280v1` is formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Following Section 2 of the paper, the asymptotic proof is carried out for the parameter $j = 2$ on the two-dimensional unit square $[0, 1]^2$ while the operator definitions and reproduction identities in Section 1 are formalized for general $j \ge 1$ and $n \ge j$.

## Mathematical Overview

For $j \ge 2$ and $n \ge j$, Aldaz, Kounchev, and Render introduced the univariate positive linear polynomial operator $B_{n, j}^{[1]} : C([0, 1]) \to C([0, 1])$ fixing $e_0(x) = 1$ and $e_j(x) = x^j$, defined at nodes
$$t_{n, k}^j = \left(\frac{k(k - 1)\cdots(k - j + 1)}{n(n - 1)\cdots(n - j + 1)}\right)^{1 / j}, \qquad 0 \le k \le n,$$
together with its bivariate tensor-product extension $B_{n, j}^{[2]} = B_{n, j}^{[1]} \otimes B_{n, j}^{[1]}$ on $C([0, 1]^2)$.

For $j = 2$, $f \in C^2([0, 1]^2)$, and $(x, y) \in (0, 1]^2$, the main theorem (`Papers.arxiv_2301_01280.tendsto_akrBivariate_voronovskaja`) establishes the Voronovskaja-type asymptotic formula
$$\lim_{n \to \infty} n\left(B_{n, 2}^{[2]} f(x, y) - f(x, y)\right) = \frac{x(1 - x)}{2} f''_{x^2}(x, y) + \frac{y(1 - y)}{2} f''_{y^2}(x, y) - \frac{1 - x}{2} f'_x(x, y) - \frac{1 - y}{2} f'_y(x, y),$$
combining the node-discrepancy remainder estimate $\lim_{n \to \infty} n \sum_{k=1}^n p_{n, k}(x) R(n, k) = 0$ for $0 < x \le 1$, a second-order bivariate Lagrange Taylor decomposition of $n(B_{n, 2}^{[2]} f - B_n^{[2]} f) = E_n f + F_n f + G_n f$, and the classical bivariate Bernstein Voronovskaja theorem on $[0, 1]^2$. All paper-specific declarations reside in `namespace Papers.arxiv_2301_01280`.

## Section-to-Module Mapping

| Paper section / item | Lean module | Principal declarations |
|:--- |:--- |:--- |
| Section 1: AKR nodes $t_{n, k}^j$, univariate AKR operator $B_{n, j}^{[1]}$, reproduction of $e_0$ and $e_j$ | `Papers/arxiv_2301_01280/Operators.lean` | `akrNode`, `coe_akrNode_eq_prod_range`, `coe_akrNode_two`, `akrUnivariate`, `akrUnivariate_one`, `akrUnivariate_monomial`, `exists_polynomial_natDegree_le_akrUnivariate` |
| Section 1, Eqs. (1.1)–(1.2): tensor-product bivariate operators $B_n^{[2]}$ and $B_{n, j}^{[2]}$ | `Papers/arxiv_2301_01280/Operators.lean` | `bernsteinBivariate`, `bernsteinBivariate_tensorPure`, `bernsteinBivariate_eq_iterated`, `tendsto_bernsteinBivariate`, `akrBivariate`, `akrBivariate_tensorPure`, `akrBivariate_eq_iterated` |
| Section 2, Eqs. (2.1)–(2.5) and Lemma 2.1: remainder $R(n, k)$ bounds and asymptotic vanishing | `Papers/arxiv_2301_01280/Operators.lean` | `akrRemainder`, `akrRemainder_zero`, `akrRemainder_nonneg`, `akrNodeTwo_sub_mem_Icc`, `akrRemainder_le`, `tendsto_mul_sum_bernstein_akrRemainder`, `tendsto_half_sum_one_sub_div_add_akrRemainder` |
| Section 2: $C^2([0, 1]^2)$ partial-derivative bridges, Schwarz symmetry, and bivariate Taylor remainders | `Papers/arxiv_2301_01280/SquareTaylor.lean` | `derivWithin_slice_fst_eq_fderivWithin`, `derivWithin_slice_snd_eq_fderivWithin`, `iteratedDerivWithin_two_slice_fst_eq`, `iteratedDerivWithin_two_slice_snd_eq`, `derivWithin_mixed_slice_symm`, `exists_lagrange_remainder_unitSquare`, `forall_eps_exists_taylor2_bound_unitSquare` |
| Section 2, Theorem 2.1 and Eqs. (2.6)–(2.11): univariate & bivariate Voronovskaja formulas, boundary regimes, and sharpness witnesses | `Papers/arxiv_2301_01280/Voronovskaja.lean` | `tendsto_akrUnivariate_voronovskaja`, `tendsto_bernsteinBivariate_voronovskaja`, `akrDriftX`, `akrDriftY`, `akrTaylorRem`, `tendsto_akrTaylorRem`, `tendsto_akrDriftX`, `tendsto_akrDriftY`, `tendsto_akrBivariate_sub_bernsteinBivariate`, `tendsto_akrBivariate_voronovskaja`, `tendsto_akrBivariate_voronovskaja_fderivWithin`, `tendsto_akrBivariate_voronovskaja_of_contDiff`, `exists_nontrivial_akrBivariate_voronovskaja_witness`, `not_tendsto_akrBivariate_voronovskaja_at_zero_left`, `not_tendsto_akrBivariate_voronovskaja_at_zero_right` |
| Paper umbrella | `Papers/arxiv_2301_01280/` | Re-exports `Operators`, `SquareTaylor`, and `Voronovskaja` |
