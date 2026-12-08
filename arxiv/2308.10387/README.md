# Formalization of `arXiv:2308.10387v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Myungho Kim, SungSoon Kim, *Modified Ariki-Koike algebra and Yokonuma-Hecke like
relations* (`arXiv:2308.10387v2`, DOI: `10.1007/s10468-024-10286-6`,
`main.tex`).

### 1. Index transposition in Proposition 3.3

- **Printed statement**: For $1 \le i \le n$ and $1 \le j \le n - 1$,
  $g_j t_i = t_{s_i(j)} g_j$.
- **Note**: The indices $i$ and $j$ in $s_i(j)$ are transposed. In particular, $s_i$ is
  not defined when $i = n$, and even when $1 \le i \le n - 1$ the printed identity fails. The
  body of the proof and Theorem 3.11(3) establish and use the intended relation
  $g_j t_i = t_{s_j(i)} g_j$.
- **Counterexample**: `Papers.arxiv_2308_10387.actiongi_typo_counterexample` in
  `Papers/arxiv_2308_10387/YokonumaRelations.lean` constructs $\mathcal{H}_{4,2}(\mathbb{Q}, 1,
  0, 1)$ (satisfying all standing hypotheses: $\mathbb{Q}$ is an integral domain, $q = 1 \in
  \mathbb{Q}^\times$, $\Delta = 1 \in \mathbb{Q}^\times$) and proves for $j = 1$, $i = 3$
  (0-based $j = 0$, $i = 2$) that $g_1 t_3 \ne t_{s_3(1)} g_1$.
- **Formalized statement**: `Papers.arxiv_2308_10387.g_mul_t` proves
  $g_j t_i = t_{s_j(i)} g_j$ for all $1 \le i \le n$ and $1 \le j \le n - 1$.

### 2. Subscript in Remark 3.12

- **Printed statement**: For $R = \mathbb{C}[q, q^{-1}]$ and
  $u_k := e^{\frac{2\pi\sqrt{-1}k}{r}}$ ($1 \le k \le r$),
  $e_i = \frac{1}{r} \sum_{s=0}^{r-1} t_i^s t_i^{r-s}$.
- **Note**: Both factors in the summand carry the subscript $i$ rather than $i$ and
  $i + 1$. Since $t_i^r = 1$ under this cyclotomic specialization, each summand equals
  $t_i^s t_i^{r-s} = t_i^r = 1$, so the printed right-hand side equals $1$, whereas $e_i \ne 1$
  whenever $r \ge 2$ and $n \ge 2$.
- **Counterexample**: `Papers.arxiv_2308_10387.cyclotomic_e_typo_counterexample` in
  `Papers/arxiv_2308_10387/Presentations.lean` instantiates the exact ring and parameters of
  Remark 3.12 with $R = \mathbb{C}[q, q^{-1}]$ (`LaurentPolynomial ℂ`), $n = 2$, $r = 2$,
  $u_1 = -1$, $u_2 = 1$, and proves
  $e_1 \ne \frac{1}{2} \sum_{s=0}^{1} t_1^s t_1^{2-s}$.
- **Formalized statement**: `Papers.arxiv_2308_10387.e_eq_cyclotomic_sum` proves the intended
  Yokonuma-Hecke idempotent identity
  $e_i = \frac{1}{r} \sum_{s=0}^{r-1} t_i^s t_{i+1}^{r-s}$ whenever $r$ is invertible in $R$ and
  $u_k = \zeta^k$ for a primitive $r$-th root of unity $\zeta \in R$.

### 3. Index range in Proposition 3.6(2)

- **Printed statement**: $g_i g_{i+1} g_i = g_{i+1} g_i g_{i+1}$ for $1 \le i \le n - 1$.
- **Note**: Since the generators $g_1, \ldots, g_{n-1}$ are indexed by $1 \le i \le n - 1$,
  $g_{i+1}$ is undefined when $i = n - 1$; the intended index range for the braid relation is
  $1 \le i \le n - 2$.
- **Formalized statement**: `Papers.arxiv_2308_10387.g_braid` (and `g_braid_symm`) in
  `Papers/arxiv_2308_10387/YokonumaRelations.lean` proves $g_i g_j g_i = g_j g_i g_j$ for
  $i, j \in \mathrm{Fin}\ (n - 1)$ with $i + 1 = j$ (corresponding to $1 \le i \le n - 2$).

### 4. Index range in Lemma 5.2

- **Printed statement**: The conjugation identity expressing $e_{i,j}$ in terms of $e_i$ and
  $g_{i+1}, \ldots, g_{j-1}$ is stated for $1 \le i < j \le n - 1$.
- **Note**: Restricting to $j \le n - 1$ omits the case $j = n$, which is required in
  Proposition 5.4(2) to express all orbit idempotents $b_{[k]}$ in terms of $\{g_m\}$ and
  $\{e_m\}$.
- **Formalized statement**: `Papers.arxiv_2308_10387.ePair_eq_conj_e` in
  `Papers/arxiv_2308_10387/FixedSubalgebra.lean` proves the conjugation formula over the full
  range $1 \le i < j \le n$ (`i < j` in `Fin n`).

## Source & Attribution

- **Title**: *Modified Ariki-Koike algebra and Yokonuma-Hecke like relations*
- **Author(s)**: Myungho Kim, SungSoon Kim
- **Copyright**: Copyright © 2024 Myungho Kim, SungSoon Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.10387v2 (`arXiv:2308.10387v2`); DOI: https://doi.org/10.1007/s10468-024-10286-6; Algebras and Representation Theory
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of all compiled mathematical
definitions, lemmas, propositions, theorems, corollaries, and examples in `arXiv:2308.10387v2`
(`main.tex`), proved entirely under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) with no external axioms or megatheorems.

Where the paper works over an integral domain $R$, every result is formalized over an arbitrary
commutative ring $R$ with $q \in R^\times$ and invertible Vandermonde determinant
$\Delta = \prod_{i > j} (u_i - u_j) \in R^\times$, strictly generalizing the integral domain
setting. Shoji's basis theorem (cited as Theorem 2.3 in the paper) is also proved directly from
scratch via the Sakamoto-Shoji representation.

All declarations live strictly inside `namespace Papers.arxiv_2308_10387` and are exported by
`Papers/arxiv_2308_10387/`.

## Module Map

| Module | Paper Section | Contents |
|:--- |:--- |:--- |
| `Interpolation.lean` | Section 2 | Vandermonde determinant `vandermondeDet`, Lagrange basis polynomials `lagrangeBasisPoly`, uniqueness and adjugate characterization of `interpPoly` ($F_c$), and elementary symmetric expansion of the nodal polynomial. |
| `Defs.lean` | Section 2 | `ModifiedArikiKoikeAlgebra` (Definition 2.1), generators `t`, `T`, elements `B`, universal homomorphism `lift`, equation (2.11), `heckeHom`, `Tw`, and `polySubalgebra`. |
| `SakamotoShojiRep.lean` | Section 2 | Sakamoto-Shoji representation `regularRep` and linear independence of Shoji's basis family `shojiBasisVec`. |
| `Basic.lean` | Section 2 | Shoji's basis `shojiBasis` (Theorem 2.3), faithfulness `regularRep_injective`, Iwahori-Hecke subalgebra isomorphism `heckeSubalgebraEquiv`, `polyMonomialBasis`, and `polyQuotAlgEquiv`. |
| `Idempotents.lean` | Section 2.1 | Multivariate Lagrange polynomials `tildeB`, orthogonal idempotent basis `idempotentBasis` (Lemma 2.4), `B_eq_sum_b`, and `T_mul_b_sub_b_mul_T` (Lemma 2.5). |
| `SymmetricActions.lean` | Section 2.2 | Commuting $\mathfrak{S}(n)$ and $\mathfrak{S}(r)$ actions (`symNPolyAction`, `symRPolyAction`), `OrderedPartition` and `orderedPartitionEquiv` (Remark 2.6), orbit criterion `sameSymROrbit_iff` (equation (2.18)), and `T_mul_eq_mul_T_of_symN_fixed` (Lemma 2.7). |
| `YokonumaRelations.lean` | Section 3 (part 1) | Elements `B'`, `e`, `g`, equation (3.2), `example_n3_r2`, `g_mul_t` and `g_mul_poly` (Proposition 3.3, plus `actiongi_typo_counterexample`), `g_mul_B'` and `T_mul_B'` (Lemma 3.4), `g_mul_self` (Proposition 3.5), `g_comm` and `g_braid` (Proposition 3.6), Matsumoto elements `gw` (Lemmas 3.7 and 3.8), `gMonomialBasis` (Theorem 3.9), and `gIdempotentBasis` (Corollary 3.10). |
| `Presentations.lean` | Section 3 (part 2) | Yokonuma-Hecke-like presentation `YokonumaLikeAlgebra` and `yokonumaLikeEquiv` (Theorem 3.11), generator-fixing `antiInvolution`, cyclotomic specialization `e_eq_cyclotomic_sum` and `cyclotomic_e_typo_counterexample` (Remark 3.12), parameter-free presentation `ParamFreeAlgebra` and `paramFreeEquiv` (Theorem 3.14), and parameter-independence isomorphism `paramIndepEquiv` (Corollary 3.15). |
| `Trace.lean` | Section 4 | Trace linear map `tau`, remainder and product formulas `tau_aeval_t` (equation (4.2)) and `tau_prod_aeval_t` (equation (4.3)), `tau_gw_mul_gw` and `tau_poly_mul_gw_mul_gw` (Lemma 4.1), trace symmetry `tau_mul_comm` (Corollary 4.2), `tau_t_pow_add` (Lemma 4.4), `tau_t_pow_mul_dualSum` (Lemma 4.5), explicit dual basis `gMonomialDualBasis` (Proposition 4.6), and `tau_isSymmetricFrobeniusFunctional` (Corollary 4.7, on `LinearMap.IsSymmetricFrobeniusFunctional`). |
| `FixedSubalgebra.lean` | Section 5 | $\mathfrak{S}(r)$-action `symRAction` (Proposition 5.1), pair idempotents `ePair` and conjugation formula `ePair_eq_conj_e` (Lemma 5.2), orbit idempotents `bOrbit` and product formula `bOrbit_eq_prod_ePair` (Lemma 5.3), `fixedSubalgebraBasis` and `adjoin_g_union_e_eq_fixedSubalgebra` (Proposition 5.4), and joint non-degenerate witness `nondegenerate_domain_witness`. |
