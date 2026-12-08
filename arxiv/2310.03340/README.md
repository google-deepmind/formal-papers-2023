# Constant Rank Subspaces of Alternating Bilinear Forms from Galois Theory

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of every compiled definition, lemma, proposition, theorem, corollary, and
mathematical remark in Ashish Gupta and Sugata Mandal, *Constant rank subspaces of alternating
bilinear forms from Galois Theory* (`arXiv:2310.03340v1`). All results are proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, megatheorems,
or external conjecture hypotheses.

## Formalization Notes

The notes below record two minor boundary and index discrepancies in the compiled source of Ashish Gupta
and Sugata Mandal, *Constant rank subspaces of alternating bilinear forms from Galois Theory*
(`arXiv:2310.03340v1`, `main.tex`), together with their Lean 4
counterexamples and amended statements.

### 1. Theorem A at $k = 1$ ($n = 2$)

- **Location in `arXiv:2310.03340v1`**: Section 1, Theorem A (`main.tex:138-145`) and Section 4.1
  (`main.tex:386-396`).
- **Compiled statement**: For a field $K$ ($\mathrm{char}(K) \neq 2$), $n = 2k$ with odd $k \ge 1$,
  and a cyclic Galois extension $L / K$ of degree $n$ with $\mathrm{Gal}(L / K) = \langle \sigma
  \rangle$, $A^1 = \mathcal{U}_1 \oplus \mathcal{V}_1$ where $\mathcal{U}_1$ is an $n$-subspace of
  dimension $k$ and $\mathcal{V}_1$ is an $(n - 2)$-subspace of dimension $k$.
- **Note**: When $k = 1$, $n = 2$ and $\sigma$ has order $2$ (an involution). By Section 1
  (`main.tex:96, 127`), $A^1 = B^1$ has $K$-dimension $n / 2 = 1$ (rather than $2k = 2$) and every
  nonzero form in $A^1$ has rank $2$; moreover, a $0$-subspace of $\mathrm{Alt}_K(L)$ cannot have
  dimension $1$ because every nonzero form in a $0$-subspace would have rank $0$, which forces the
  form itself to vanish in characteristic $\neq 2$. In the proof (`main.tex:394`), the isomorphism
  $b \mapsto f_{b,\sigma}$ from Remark 2.1 requires $\sigma^2 \neq 1$, which holds precisely for
  odd $k \ge 3$.
- **Counterexample and formalization**:
  - Counterexample over $\mathbb{Q}(\zeta_4)/\mathbb{Q}$ ($\mathrm{char}(\mathbb{Q}) = 0 \neq 2$,
    cyclic of degree $n = 2 \cdot 1$):
    `Papers.arxiv_2310_03340.exists_gen_not_constRank_decomp_cyclotomicFour` (and over arbitrary
    quadratic cyclic extensions: `not_exists_constRank_decomp_of_finrank_eq_two`) in
    `Papers/arxiv-2310.03340/TheoremA.lean`.
  - Amended statement for odd $k \ge 3$:
    `Papers.arxiv_2310_03340.exists_constRank_decomp_of_finrank_eq_two_mul_odd` and
    `Papers.arxiv_2310_03340.exists_constRank_directSum_of_finrank_eq_two_mul_odd` in
    `Papers/arxiv-2310.03340/TheoremA.lean`.
  - Note: Corollary 4.1 (which explicitly assumes $\mathrm{ord}(\sigma^i) \neq 2$) and
    Corollary 4.2 (where the index set $[1, n/2)$ is empty when $k = 1$ so
    $\mathrm{Alt}_K(L) = B^1$) hold as stated for all odd $k \ge 1$
    (`odd_altSubmodule_directSum_isInternal`).

### 2. Corollary 4.3 Dimension and Rank Formulas When $\mathrm{ord}(\sigma^i) < n$

- **Location in `arXiv:2310.03340v1`**: Section 4.2, Corollary 4.3 (`main.tex:459-471`).
- **Compiled statement**: In the situation of Theorem B, if $\mathrm{ord}(\sigma^i) = 2^\beta k'$
  ($\beta \ge 2$, $k'$ odd), then $A^i = \mathcal{V}_1^i \oplus \mathcal{V}_2^i \oplus
  \mathcal{E}_1^i \oplus \cdots \oplus \mathcal{E}_{\beta - 1}^i$, where (i) $\mathcal{E}_k^i$ is
  an $n$-subspace of dimension $n / 2^i$ for $1 \le k \le \beta - 1$, and (ii) $\mathcal{V}_j^i$ is
  an $(n - 2)$-subspace of dimension $k' n / \mathrm{ord}(\sigma^i)$ for $1 \le j \le 2$.
- **Note**: In (i), the exponent in $n / 2^i$ uses the automorphism power $i$ instead of the
  summand index $k$ ($1 \le k \le \beta - 1$): transferring the $L_i$-subspace $E_k(L / L_i)$ of
  $L_i$-dimension $\mathrm{ord}(\sigma^i) / 2^k$ across $[L_i : K] = n / \mathrm{ord}(\sigma^i)$
  gives $K$-dimension $(n / \mathrm{ord}(\sigma^i)) \cdot (\mathrm{ord}(\sigma^i) / 2^k) = n / 2^k$.
  In (ii), as noted in the proof (`main.tex:473`), a degenerate nonzero form in $A^i$ has rank
  $n - 2 n / \mathrm{ord}(\sigma^i)$ by Lemma 2.4,
  which equals $n - 2$ only when $\mathrm{ord}(\sigma^i) = n$. For example, when $n = 8$ and
  $i = 2$, $\mathrm{ord}(\sigma^2) = 4 = 2^2 \cdot 1$ ($\beta = 2$), every nonzero form in $A^2$
  has rank $8$ or $4$ (never $8 - 2 = 6$), and $2 + 2 + 8 / 2^2 = 6 < 8 = \dim_K(A^2)$.
- **Counterexample and formalization**:
  - Counterexample over $\mathbb{Q}$ ($n = 8 = 2^3 \cdot 1$, $-1 \notin \mathbb{Q}^2$, cyclic
    degree-$8$ extension $L / \mathbb{Q}$ with $-1 \notin L^2$, evaluated at $i = 2$):
    `Papers.arxiv_2310_03340.exists_cyclic_eight_over_rat_not_compiled_corollary44` (and over
    arbitrary degree-$8$ cyclic extensions:
    `not_exists_compiled_corollary44_decomp_of_finrank_eq_eight`) in
    `Papers/arxiv-2310.03340/TheoremB.lean`.
  - Amended statement with $\dim_K(\mathcal{E}_r^i) = n / 2^r$ ($1 \le r \le \beta - 1$) and
    degenerate rank $n - 2(n / \mathrm{ord}(\sigma^i))$:
    `Papers.arxiv_2310_03340.HasSkewSubspacePowConstRankDecomp`,
    `Papers.arxiv_2310_03340.skewSubspace_pow_decomp_of_not_isSquare_neg_one`, and
    `Papers.arxiv_2310_03340.exists_cyclic_skewSubspace_decomp_of_numberField` in
    `Papers/arxiv-2310.03340/TheoremB.lean`.

## Source & Attribution

- **Title**: *Constant rank subspaces of alternating bilinear forms from Galois Theory*
- **Author(s)**: Ashish Gupta, Sugata Mandal
- **Copyright**: Copyright © 2023 Ashish Gupta, Sugata Mandal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.03340 (`arXiv:2310.03340`, version `arXiv:2310.03340v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary & Canonical Carriers

Given a finite Galois field extension $L / K$ of degree $n = [L : K]$ ($\mathrm{char}(K) \neq 2$)
with Galois group $G = \mathrm{Gal}(L / K)$, each automorphism $\sigma \in G$ and element $b \in L$
determine an alternating $K$-bilinear form

$$f_{b,\sigma}(x, y) = \mathrm{Tr}_{L/K}\bigl(b(x\sigma(y) - \sigma(x)y)\bigr)$$

spanning a subspace $A^\sigma = \{f_{b,\sigma} \mid b \in L\} \le \mathrm{Alt}_K(L)$. A subspace
$\mathcal{W} \le \mathrm{Alt}_K(L)$ is a *$k$-subspace* if every nonzero form in $\mathcal{W}$ has
rank $k$. Using Hilbert's Theorem 90, cyclic eigenspace decompositions, number-theoretic
compositum constructions, Frobenius actions on finite and unramified $p$-adic extensions, and
Legendre's ternary quadratic theorem, the paper decomposes $A^\sigma$ and $\mathrm{Alt}_K(L)$ into
constant-rank subspaces across general fields (Theorem A), algebraic number fields (Theorem B),
finite fields (Theorem C), and $p$-adic fields $\mathbb{Q}_p$ (Theorem D), and shows that the
maximum dimension of a $4$-subspace inside $A^\sigma \le \mathrm{Alt}_{\mathbb{Q}}(\mathbb{Q}(\zeta_5))$
is $3$.

All statements are formulated on canonical shared carriers:

- Alternating bilinear forms: `LinearMap.BilinMap.altSubmodule K V K` and `LinearMap.BilinForm K V`
  (`PaperLib.LinearAlgebra.Alternating.Basis`).
- Galois theory, fixed fields, and Hilbert's Theorem 90: `IsGalois`, `IntermediateField.fixedField`,
  `Algebra.trace`, `Algebra.norm`, and `TauCeti.exists_smul_div_eq_iff_norm_eq_one`
  (`TauCeti.FieldTheory.Galois.Hilbert90`).
- Number fields and cyclotomic composita: `NumberField`, `CyclotomicField`, and
  `IsCyclotomicExtension.galEquivProd` (`TauCeti.NumberTheory.NumberField.Cyclotomic.Compositum`).
- Finite and $p$-adic unramified fields: `Padic` (`ℚ_[p]`), `TauCeti.unramifiedExtension`,
  `TauCeti.frobeniusAlgEquiv`, `TauCeti.padicTwoSquareClassBasis`, and `TauCeti.hilbertSymbol`
  (`TauCeti.NumberTheory.LocalField.*`).
- Ternary quadratic forms and Legendre's theorem: `QuadraticMap.weightedSumSquares` and
  `Int.exists_nontrivial_diagTernary_eq_zero_iff`
  (`PaperLib.NumberTheory.QuadraticForm.Legendre`).

## Module Architecture & Source Correspondence

All paper declarations reside in `namespace Papers.arxiv_2310_03340` and are re-exported by
`Papers/arxiv_2310_03340/`:

| Module | Paper Scope (`arXiv:2310.03340v1`) | Principal Lean Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv-2310.03340/SkewForms.lean` | Sec. 1 (Eq. (1.1)) & Sec. 2 (Lemmas 2.1–2.4, Remark 2.1) | `bilinRank`, `IsConstRankSubspace`, `skewForm`, `skewFormMap`, `skewSubspace`, `not_nondegenerate_skewForm_iff`, `bilinRank_skewForm_of_exists_sq_div`, `bilinRank_skewForm_of_forall_sq_div_ne`, `exists_nondegenerate_skewForm_of_even_orderOf`, `skewFormEquivOfSqNeOne`, `finrank_skewSubspace_of_orderOf_eq_two`, `bilinRank_skewForm_of_odd_orderOf`, `bilinRank_skewForm_of_orderOf_eq_two_mul` |
| `Papers/arxiv-2310.03340/Decompositions.lean` | Sec. 1 Thm. 1 (Eq. (1.2)), Thm. 2 (Eq. (1.3)), cyclic decomposition (Eq. (1.4)) | `iSupIndep_skewSubspace`, `odd_directSum_isInternal_of_reps`, `exists_odd_directSum_isInternal`, `even_directSum_isInternal_of_reps`, `exists_even_directSum_isInternal`, `cyclic_even_directSum_isInternal` |
| `Papers/arxiv-2310.03340/Transfer.lean` | Sec. 3 Notation 1, Prop. 3.1 (Eqs. (3.1)–(3.2)), Remark 3.1 | `fixedSubfield`, `not_nondegenerate_skewForm_iff_norm_div_eq_one`, `not_nondegenerate_skewForm_iff_norm_mem_range`, `skewSubspaceEquivFixedSubfield`, `nondegenerate_skewForm_iff_fixedSubfield`, `transferSkewSubspace`, `finrank_transferSkewSubspace`, `isConstRankSubspace_finrank_transferSkewSubspace`, `isConstRankSubspace_sub_two_transferSkewSubspace` |
| `Papers/arxiv-2310.03340/CyclicEigenspaces.lean` | Sec. 3 Lemmas 3.1–3.3 & Eq. (4.1) | `eigenspacePos`, `eigenspaceNeg`, `isInternal_eigenspace_decomp`, `isInternal_skewSubspace_eigenspace_decomp`, `skewNormWitness`, `not_nondegenerate_skewForm_iff_of_mem_eigenspaceNeg`, `nondegenerate_skewForm_of_mem_eigenspaceNeg_half`, `not_nondegenerate_skewForm_of_mem_eigenspacePos`, `not_nondegenerate_skewForm_of_mem_eigenspaceNeg` |
| `Papers/arxiv-2310.03340/TheoremA.lean` | Sec. 1 & 4.1 Theorem A (Eq. (1.5)), Corollaries 4.1–4.2 | `exists_gen_not_constRank_decomp_cyclotomicFour`, `exists_constRank_decomp_of_finrank_eq_two_mul_odd`, `exists_constRank_directSum_of_finrank_eq_two_mul_odd`, `exists_constRank_decomp_of_orderOf_mod_four_eq_two`, `odd_altSubmodule_directSum_isInternal` |
| `Papers/arxiv-2310.03340/TheoremB.lean` | Sec. 1 & 4.1–4.2 Remark 4.1, Theorem B (Eq. (1.6)), Corollaries 4.3–4.4, Remark 4.2 | `HasSkewSubspaceConstRankDecomp`, `HasSkewSubspacePowConstRankDecomp`, `HasAltConstRankDecomp`, `exists_constRank_half_subspace_of_even_orderOf`, `skewSubspace_decomp_of_not_isSquare_neg_one`, `skewSubspace_pow_decomp_of_not_isSquare_neg_one`, `not_exists_compiled_corollary44_decomp_of_finrank_eq_eight`, `altSubmodule_decomp_of_not_isSquare_neg_one`, `irreducible_X_pow_four_add_one_iff`, `skewSubspace_decomp_of_irreducible_X_pow_four_add_one`, `exists_cyclic_skewSubspace_decomp_of_numberField`, `exists_cyclic_eight_over_rat_not_compiled_corollary44` |
| `Papers/arxiv-2310.03340/FiniteAndPadicFields.lean` | Sec. 1 & 5 Theorem C (Eqs. (1.7)–(1.8)), Remark 5.1, Theorem D, Remark 5.2 ($p = 2$) | `finiteField_skewSubspace_decomp_of_le`, `finiteField_skewSubspace_decomp_of_gt_of_odd_part_eq_one`, `not_nondegenerate_skewForm_pow_iff_remark`, `exists_degenerate_and_nondegenerate_on_eigenspaceNeg`, `padicUnramifiedExt_skewSubspace_decomp`, `exists_cyclic_padic_skewSubspace_decomp`, `irreducible_X_pow_four_add_one_padicTwo`, `not_isSquare_neg_one_of_cyclic_four_dvd_finrank`, `padicTwo_cyclic_decomp`, `padicTwo_unramifiedExt_decomp`, `exists_cyclic_padicTwo_altSubmodule_decomp` |
| `Papers/arxiv-2310.03340/RatDegreeFourWitness.lean` | Sec. 6 (Proposition 6.1, Theorems 6.1–6.2) | `ratFifthCyclotomic`, `ratFifthQuadForm`, `exists_four_subspace_iff_exists_totally_anisotropic`, `sSup_dim_four_subspace_eq_sSup_dim_totally_anisotropic`, `legendre_ternary_quadratic`, `witnessSkewSubspace`, `max_dim_four_subspace_eq_three`, `sSup_dim_four_subspace_eq_three` |

Companion paper-independent module added in `PaperLib/`:

- `PaperLib/NumberTheory/QuadraticForm/Legendre.lean`: Legendre's ternary quadratic theorem over
  $\mathbb{Z}$ (`Int.exists_nontrivial_diagTernary_eq_zero_iff`) and $\mathbb{Q}$
  (`QuadraticForm.not_anisotropic_weightedSumSquares_ternary_int_iff`) together with concrete
  isotropic and anisotropic witnesses including $X^2 + Y^2 - 6 Z^2 = 0$.

See `## Formalization Notes` for two compiled-source boundary/index discrepancies in Theorem A ($k = 1$) and
Corollary 4.3 ($n / 2^i$ and $n - 2$ when $\mathrm{ord}(\sigma^i) < n$), together with their
formalized counterexamples and repairs.
