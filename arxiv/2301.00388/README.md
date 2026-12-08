# Conservative algebras of 2-dimensional algebras, V

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of the compiled mathematical content (`main.tex`, lines 110–2272) of *"Conservative algebras of $2$-dimensional algebras, V"*.

## Source & Attribution

- **Title**: *Conservative algebras of $2$-dimensional algebras, V*
- **Author(s)**: Ivan Kaygorodov, Dolores Martín Barquero, Cándido Martín González
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2301.00388 (`arXiv:2301.00388v1`; single staged LaTeX source with no separate `vN` revision metadata file); DOI: https://doi.org/10.33048/semi.2025.22.039 (*Siberian Electronic Mathematical Reports*, Vol. 22, 2025).
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled TeX scope**: Formalizes every compiled theorem, proposition, lemma, corollary, and mathematical remark in `main.tex` lines 110–2272 (stopping at `\end{document}` at line 2272). Uncompiled material excluded by TeX compilation—specifically `\remove{...}` blocks (lines 657–724, 1178–1233, 1319–1375, 1377–1383, 1635–1645), `%`-commented passages, and lines 2273–2652 after `\end{document}`—is not part of the compiled article and is excluded.
- **Repaired statements & counterexamples**: Compiled statement and proof discrepancies identified during formalization are repaired under sharp hypotheses in the main modules and witnessed by concrete machine-verified counterexamples in [`ErrataCounterexamples.lean`](Papers/arxiv_2301_00388/ErrataCounterexamples.lean) (see `## Formalization Notes` below).

## Shared Carriers & Foundations Reused

Rather than duplicating standard structures locally, all theorems are stated directly on canonical upstream types:

- **Non-associative multiplication algebras & Kantor algebras** (`PaperLib.Algebra.NonAssociative.MultiplicationAlgebra`, `PaperLib.Algebra.TwoDimAlgebra.Basic`): `NonAssocAlgebra.mulAlg`, `NonAssocAlgebra.unitalMulAlg`, `NonAssocAlgebra.basisLe`, `NonAssocAlgebra.basisTree`, `NonAssocAlgebra.IsMonomialBasis`, `NonAssocAlgebra.traceBilinRadical`, `NonAssocAlgebra.KantorAlg`, `NonAssocAlgebra.isConservative_kantorAlg`, `NonAssocAlgebra.IsSimple`, `NonAssocAlgebra.IsTwoSidedIdealSubmodule`, `NonAssocAlgebra.IsLeftIdealSubmodule`, `NonAssocAlgebra.IsConservative`, `NonAssocAlgebra.IsTerminal`, `NonAssocAlgebra.IsLeftQuasiunit`.
- **Affine group, Lie derivations, dual numbers & Jacobson radicals** (`TauCeti`): `TauCeti.AffineGroup`, `TauCeti.derivationLieAlgebra`, `TauCeti.nonUnitalJacobson`, dual-number tangent computations, and explicit determinant APIs.
- **Group functors, tensor scalar extensions & linear algebra** (`Mathlib`): `CommAlgCat`, `Grp`, `SemidirectProduct`, `TensorProduct`, `LinearMap.charpoly`, `Ideal.Quotient`, `Localization.Away`.

## Module Inventory

| Module | Compiled TeX (`main.tex`) | Key Declarations (`Papers.arxiv_2301_00388`) |
| :--- | :--- | :--- |
| [`Papers/arxiv_2301_00388/`](Papers/arxiv_2301_00388/) | Full compiled paper (110–2272) | Umbrella re-exporting all 17 paper modules |
| [`KantorAlgebras.lean`](Papers/arxiv_2301_00388/KantorAlgebras.lean) | 134–223, 478–745, 1385–1419 | `NonUnitalAlgAut`, `S2`, `W2`, `W2Full`, `s2ToW2`, `w2ToW2Full`, `w2FullEquivKantorAlg`, `aff2Subgroup`, `aff2Functor`, `aff2LieSubalgebra` |
| [`MultiplicationAlgebra.lean`](Papers/arxiv_2301_00388/MultiplicationAlgebra.lean) | §1 (189–477; `\label{ohcum}`) | `s2_stronglyConnected_of_three_ne_zero`, `s2_char3_tree_fixedPoints`, `ideal_span_of_tree_eq_of_monomial`, `simplicity_iff_graph_and_orbit`, `mulAlg_eq_top_of_centralSimple`, `mulAlg_jacobson_density`, `mulAlg_eq_top_iff_graph_and_matrixUnits`, `s2_mulAlg_eq_top_and_isSimple`, `s2_char3_structure` |
| [`AutomorphismsS2.lean`](Papers/arxiv_2301_00388/AutomorphismsS2.lean) | §2.1 Part 1 (481–560) | `s2LeftAnnihilator`, `s2AutMatA`, `s2AutA`, `s2AutEquivAff2CaseA` |
| [`AutomorphismsS2Char23.lean`](Papers/arxiv_2301_00388/AutomorphismsS2Char23.lean) | §2.1 Part 2 (562–620; `\label{reima}`) | `s2AutMatB`, `s2AutB`, `s2AutEquivAff2CaseB`, `s2AutMatC`, `s2AutC`, `s2AutEquivAff2CaseC`, `s2_aut_characterization`, `s2Aut_nonabelian_*` |
| [`DerivationsS2.lean`](Papers/arxiv_2301_00388/DerivationsS2.lean) | §2.1 Part 3 (621–655; `\label{analuf}`, Cor. 651) | `s2ScalarExtensionEquiv`, `autFunctorS2`, `autFunctorS2IsoAff2`, `derivationLieAlgebraS2EquivAff2` |
| [`MultiplicationW2.lean`](Papers/arxiv_2301_00388/MultiplicationW2.lean) | §2.2 (727–943; `\label{fooo}`) | `w2_stronglyConnected_of_three_ne_zero`, `w2Char3Ideal`, `nilpotent_twoSidedIdeal_le_nonUnitalJacobson`, `w2_mulAlg_eq_top_and_isSimple`, `w2_char3_structure` |
| [`AutomorphismsW2.lean`](Papers/arxiv_2301_00388/AutomorphismsW2.lean) | §2.2.1 (945–1176; `\label{ecniuq}`–`\label{Lemma}`) | `w2LeftMul_charpoly_aut_invariant`, `ell1_aut_invariant`–`6`, `w2_ecniuq`, `w2_elady`, `w2_samortoy`, `w2_edrem`, `w2_euqelad`, `w2_oiverp`, `w2Aut`, `w2AutEquivS2Aut`, `w2AutEquivAff2`, `autFunctorW2IsoAff2` |
| [`AutomorphismsW2Char3.lean`](Papers/arxiv_2301_00388/AutomorphismsW2Char3.lean) | §2.2.2 (1237–1317; `\label{tramart}`) | `w2Char3SquareSubmodule`, `w2Aut_char3_e4_pedocom`, `w2AutChar3Mat`, `w2AutChar3`, `w2AutChar3EquivProdAff2`, `w2AutChar3_center_equiv`, `w2AutChar3_quotient_equiv` |
| [`MultiplicationW2Full.lean`](Papers/arxiv_2301_00388/MultiplicationW2Full.lean) | §2.3 Case A (1385–1564; `\label{norbacne}` (A)) | `w2Full_e_mul_e`, `w2Full_stronglyConnected_of_ne_two_three`, `w2Full_mulAlg_eq_top_and_isSimple`, `stab62Subalg`, `stab62QuotAlgHom`, `w2Full_stab62_rad_summary` |
| [`MultiplicationW2FullChar2.lean`](Papers/arxiv_2301_00388/MultiplicationW2FullChar2.lean) | §2.3 Case B (1447–1510; `\label{norbacne}` (B)) | `w2FullChar2Ideal`, `w2FullChar2QuotEquivW2`, `w2FullChar2IdealAnn`, `w2FullChar2Ideal_no_ideal_compl`, `w2FullChar2MulQuotAlgHom`, `w2Full_char2_structure` |
| [`MultiplicationW2FullChar3.lean`](Papers/arxiv_2301_00388/MultiplicationW2FullChar3.lean) | §2.3 Case C (1450–1564; `\label{norbacne}` (C)) | `w2FullChar3Ideal`, `w2FullChar3RadGen`, `w2FullChar3Ideal_map_aut_eq`, `w2Full_char3_structure` |
| [`W2FullLeftIdeals.lean`](Papers/arxiv_2301_00388/W2FullLeftIdeals.lean) | §2.3 Left Ideals (1566–1775; `\label{monkey}`) | `w2FullLambda1`–`3`, `submodule_eq_bot_of_basis_extend_subset_ideal`, `coord_ideal_eq_top_*`, `free_submodule_rank_le`, `w2FullSpan03`/`47`/`45`/`67`, `w2Full_dim4_leftIdeal_eq_span03_or_span47_*`, `w2Full_rank2_leftIdeal_coord03_eq_zero`, `w2FullAut_e4_e5_eq`, `w2FullAut_e6_e7_eq` |
| [`AutomorphismsW2Full.lean`](Papers/arxiv_2301_00388/AutomorphismsW2Full.lean) | §2.3 Automorphisms (1832–1859; `\label{actula}`) | `w2FullSpan05`, `w2FullAut_fixes_four_leftIdeals`, `w2FullAutMat`, `w2FullAut`, `w2FullAutEquivAff2`, `autFunctorW2FullIsoAff2` |
| [`AutomorphismsW2FullChar2.lean`](Papers/arxiv_2301_00388/AutomorphismsW2FullChar2.lean) | §2.3 `2R = 0` (1861–1955; `\label{invIuno}`) | `w2FullChar2NlBasis`, `w2Full_char2_ideal_le_of_leftAnn`, `w2FullChar2AutMat`, `w2FullChar2Aut`, `w2FullChar2AutEquivSemidirectProd`, `autFunctorW2FullIsoChar2` |
| [`AutomorphismsW2FullChar3.lean`](Papers/arxiv_2301_00388/AutomorphismsW2FullChar3.lean) | §2.3 `3R = 0` (1956–2078; `\label{gfurp}`, `\eqref{frogopro}`) | `traceBilinRadical`, `traceBilinRadical_image_aut_invariant`, `remark_gfurp`, `w2FullChar3AutMat`, `w2FullChar3Aut`, `w2FullChar3AutEquivProdAff2`, `autFunctorW2FullIsoChar3` |
| [`ConservativeIdentities.lean`](Papers/arxiv_2301_00388/ConservativeIdentities.lean) | Intro & §2 (150, 168, 185, 1390, 1420–1441) | `s2_isLeftQuasiunit`, `w2_isLeftQuasiunit`, `w2Full_isLeftQuasiunit`, `s2_isTerminal`, `w2_isTerminal`, `w2Full_isConservative`, `w2Full_not_isTerminal_rat`, `w2Full_stronglyConnected` |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2301_00388/ErrataCounterexamples.lean) | Compiled TeX counterexamples (see `## Formalization Notes` below) | 11 concrete counterexample theorems across Sections 1–2 |

## Formalization Notes

This document records statement discrepancies, missing hypotheses, and typographical slips observed while formalizing the compiled source `main.tex` (lines 110–2272, stopping at `\end{document}` and excluding `\remove{...}` and `%`-commented blocks) of *"Conservative algebras of $2$-dimensional algebras, V"* by Ivan Kaygorodov, Dolores Martín Barquero, and Cándido Martín González (`arXiv:2301.00388v1`, single staged LaTeX source; DOI `10.33048/semi.2025.22.039`).

Each substantive discrepancy below is paired with both a machine-verified counterexample in `ErrataCounterexamples.lean` (proved under standard Lean axioms) and a repaired statement under sharp hypotheses in the main formalization modules.

---

### 1. Substantive Statement and Proof Discrepancies (with Verified Counterexamples)

#### 1.1 Section 1 Lemma 1 (`main.tex:270–272`) — Fixed points of `tree` require a monomial basis
- **Compiled source statement**: States that for an arbitrary basis $\mathcal{B} = (b_i)_i$ of an algebra $B$ and any fixed point $S$ of $\mathbf{tree}$, the subspace $\bigoplus_{u \in S} \mathbb{F} u$ is a two-sided ideal of $B$.
- **Discrepancy**: If $b_i b_j$ is a linear combination of two or more basis elements (rather than a scalar multiple of a single basis element), the basis-graph relation $u \ge v$ (defined by $v = T(u)$ for some $T \in \mathcal{M}_1(B)$) need not place edges from $b_0$ to the individual summands, so $\mathbf{tree}(S) = S$ does not force $b_i b_j \in \bigoplus_{u \in S} \mathbb{F} u$.
- **Counterexample (`ErrataCounterexamples.section1_lemma1_counterexample`)**: The 3-dimensional $\mathbb{Q}$-algebra `NonMonomialThreeDim` with multiplication $e_0^2 = e_1 + e_2$ and all other basis products $0$ satisfies `basisTree b {0} = {0}`, yet $\mathbb{Q} e_0$ is not closed under multiplication by $e_0$.
- **Repaired formalization**: `MultiplicationAlgebra.ideal_span_of_tree_eq_of_monomial` assumes a monomial basis (`IsMonomialBasis b`: every $b_i b_j$ is a scalar multiple of some $b_k$).

#### 1.2 Lemma `\label{caip}` (`main.tex:305–313`) — Simplicity over non-algebraically-closed fields does not force $\mathcal{M}(U) = \mathrm{End}_{\mathbb{F}}(U)$
- **Compiled source statement**: Claims that for every finite-dimensional simple $\mathbb{F}$-algebra $U$, $\mathcal{M}(U) = \mathrm{End}_{\mathbb{F}}(U)$ over an arbitrary ground field $\mathbb{F}$.
- **Discrepancy**: The proof passes to the algebraic closure $\Omega$ and equates $\dim_\Omega(\mathcal{M}(U_\Omega))$ with $\dim_\Omega(\mathrm{End}_\Omega(U_\Omega))$, which only holds when the centroid $\Gamma = \mathrm{End}_{\mathcal{M}}(U)$ equals $\mathbb{F}$ (i.e. $U$ is central simple, or $\mathbb{F}$ is algebraically closed). In general $\mathcal{M}(U) \cong \mathrm{End}_\Gamma(U)$ has strictly smaller $\mathbb{F}$-dimension $(\dim_\Gamma U)^2 \cdot [\Gamma : \mathbb{F}]$.
- **Counterexample (`ErrataCounterexamples.caip_counterexample_complex_over_real`)**: $\mathbb{C}$ viewed as a 2-dimensional simple $\mathbb{R}$-algebra satisfies `Complex.conjAe.toLinearMap ∉ mulAlg ℝ ℂ`, hence `mulAlg ℝ ℂ ≠ ⊤`.
- **Repaired formalization**: `MultiplicationAlgebra.mulAlg_eq_top_of_centralSimple` (assuming surjective centroid $\mathbb{F} \to \Gamma$) and `MultiplicationAlgebra.mulAlg_eq_top_of_algClosedSimple` (over `[IsAlgClosed F]`).

#### 1.3 Section 1 Theorem (`main.tex:356`) — Radical of $\mathcal{M}(S_2)$ in characteristic $3$
- **Compiled source statement**: Writes that in $\mathrm{char}(\mathbb{F}) = 3$, $\mathcal{M} = \mathcal{M}(S_2)$ has a 4-dimensional radical $\mathrm{rad}(\mathcal{M})$ satisfying `"rad(M) = 0"` and $\mathcal{M}/\mathrm{rad}(\mathcal{M}) \cong M_2(\mathbb{F})$.
- **Discrepancy**: The condition $\mathrm{rad}(\mathcal{M}) = 0$ conflicts with $\dim \mathrm{rad}(\mathcal{M}) = 4$; the intended property is square-zero nilpotency $(\mathrm{rad}(\mathcal{M}))^2 = 0$.
- **Counterexample (`ErrataCounterexamples.s2_char3_jacobson_nonzero`)**: Over $\mathbb{F}_3$, `TauCeti.nonUnitalJacobson (ZMod 3) (mulAlg (ZMod 3) (S2 (ZMod 3)))` is nonzero (4-dimensional).
- **Repaired formalization**: `MultiplicationAlgebra.s2_char3_structure` establishes $\dim \mathcal{M} = 8$, $\dim R = 4$, $R^2 = 0$, $R = \mathrm{rad}(\mathcal{M})$, and $\mathcal{M}/R \simeq M_2(\mathbb{F})$.

#### 1.4 Theorem `\label{norbacne}` Case (B) (`main.tex:1449`) — Structure of $\mathcal{M}(W(2))$ in characteristic $2$
- **Compiled source statement**: Writes `M(W(2)) ≅ M_6(F) ⊕ M_2(F)` in characteristic $2$ (which has dimension $36 + 4 = 40$).
- **Discrepancy**: Over a field of characteristic $2$, $\mathcal{M}(W(2))$ is 52-dimensional and non-semisimple: it is the $(6 + 2)$ stabilizer algebra of $I = \mathbb{F}(e_5 + e_8) \oplus \mathbb{F}(e_6 + e_7)$, with a 12-dimensional square-zero Jacobson radical $R$ ($R \cdot W(2) = I$) and quotient $\mathcal{M}(W(2))/R \simeq M_6(\mathbb{F}) \times M_2(\mathbb{F})$. Moreover, $I$ admits no 6-dimensional complementing two-sided ideal in $W(2)$.
- **Counterexample (`ErrataCounterexamples.w2Full_char2_mulAlg_not_iso_prod`)**: Over $\mathbb{F}_2$, `finrank (mulAlg _ W2Full) = 52 ≠ 40` and `mulAlg (ZMod 2) (W2Full (ZMod 2)) ≇ₙₐ Matrix (Fin 6) (Fin 6) (ZMod 2) × Matrix (Fin 2) (Fin 2) (ZMod 2)`.
- **Repaired formalization**: `MultiplicationW2FullChar2.w2FullChar2MulQuotAlgHom` and `w2Full_char2_structure` establish the surjective quotient homomorphism onto $M_6(\mathbb{F}) \times M_2(\mathbb{F})$ with 12-dimensional square-zero radical kernel $R$, together with `w2FullChar2Ideal_no_ideal_compl`.

#### 1.5 Lemma `\label{monkey}` (`main.tex:1603–1618`) — Independent maximal ideals in each coordinate
- **Compiled source statement**: Assumes $M \le W = \bigoplus_{i=1}^n R e_i$ has a basis extending to a basis of $W$ and $M \subset \bigoplus_{i=1}^n \mathfrak{m}_i e_i$ for maximal (or proper, line 1617) ideals $\mathfrak{m}_i \triangleleft R$, concluding $M = 0$.
- **Discrepancy**: The proof forms $S = \bigotimes_{i=1}^n R/\mathfrak{m}_i$ and tacitly treats $S$ as nonzero. When $\mathfrak{m}_1, \dots, \mathfrak{m}_n$ are distinct maximal ideals that are not all contained in a common proper ideal (so $\sum_i \mathfrak{m}_i = R$), $S = 0$ and $M \otimes_R S = 0$ yields no contradiction.
- **Counterexample (`ErrataCounterexamples.monkey_counterexample_int`)**: Over $R = \mathbb{Z}$, $M = \mathbb{Z}(2, 3) \le \mathbb{Z}^2$ extends to the basis $\{(2, 3), (1, 1)\}$ and lies in $(2) e_0 \oplus (3) e_1$, where both $(2)$ and $(3)$ are maximal, yet $M \neq 0$.
- **Repaired formalization**: `W2FullLeftIdeals.submodule_eq_bot_of_basis_extend_subset_ideal` adds the hypothesis $\bigsqcup_{i=1}^n \mathfrak{m}_i \neq \top$ (`(⨆ i, m i) ≠ ⊤`), ensuring $R / \bigsqcup_i \mathfrak{m}_i$ is nontrivial.

#### 1.6 Coordinate-Ideal Lemma (`main.tex:1621–1633`) — Proper nontrivial coordinate ideals over general commutative rings
- **Compiled source statement**: Under the same basis-extension hypotheses, writes "for each $i = 1, \dots, n$ if $p_i(R) \neq 0$ we have $p_i(W) = R$" (with two minor notation slips: $p_i(R)$ for $p_i(M)$, and $< n$ in the proof for $< k$).
- **Discrepancy**: Even reading the conclusion as $p_i(M) = R$ whenever $p_i(M) \neq 0$, the ring $S = (R/p_i(M)) \otimes_R R^{\otimes(n-1)}$ does not force $\{e_j \otimes 1_S\}_{j \neq i}$ to generate $M \otimes_R S$ unless $M$ already generates $W$ (rank $k = n$); for $k < n$, the inclusion $M \le W$ need not remain surjective after base change, nor does $p_i(M)$ have to be $0$ or $R$.
- **Counterexamples**:
  - `ErrataCounterexamples.coord_ideal_counterexample_int`: Over $\mathbb{Z}$, $M = \mathbb{Z}(2, 3) \le \mathbb{Z}^2$ extends to $\{(2, 3), (1, 1)\}$, yet $p_0(M) = (2)$ is neither $0$ nor $\mathbb{Z}$.
  - `ErrataCounterexamples.coord_ideal_counterexample_ratModXSq`: Even over a local $\mathbb{Q}$-algebra $R = \mathbb{Q}[X]/(X^2)$ (where $2, 3 \in R^\times$), $M = R(\bar{X}, 1) \le R^2$ extends to $\{(\bar{X}, 1), (1, 0)\}$, yet $p_0(M) = (\bar{X})$ is neither $0$ nor $R$.
- **Repaired formalization**: `W2FullLeftIdeals.coord_ideal_eq_top_of_field` (for fields), `coord_ideal_eq_top_of_eq_rank` (when $k = n$), and `exists_coord_isUnit_of_isLocalRing` (over local rings, at least one coordinate projection hits a unit).

#### 1.7 Strict Rank Inequality (`main.tex:1651`) — `k < n` vs `k ≤ n`
- **Compiled source statement**: Writes "If a free $R$-submodule $M$ of $R^n$ has $\dim_R(M) = k$ then $k < n$."
- **Discrepancy**: The strong rank condition for commutative rings gives $k \le n$ rather than strict $k < n$.
- **Counterexample (`ErrataCounterexamples.strong_rank_equality_counterexample`)**: $M = \top \le \mathbb{Q}^1$ has $k = n = 1$.
- **Repaired formalization**: `W2FullLeftIdeals.free_submodule_rank_le` proves `k ≤ n` (from Mathlib's `StrongRankCondition`), and `submodule_eq_span_of_basis_subset_mem` / `submodule_eq_span_castLE` prove `\eqref{equino}` without assuming $k < n$.

#### 1.8 Corollary to Lemma `\label{lema30}` (`main.tex:1685–1692`) — Rank-4 left ideals of $W(2)_R$ over disconnected/non-local rings
- **Compiled source statement**: Assumes $\frac{1}{2}, \frac{1}{3} \in R$ and that $I \le W(2)_R$ is a rank-4 free left ideal, claiming $I = \bigoplus_{j=1}^4 R e_j$ or $I = \bigoplus_{j=5}^8 R e_j$.
- **Discrepancy**: Over a commutative ring with nontrivial idempotents, splitting $R \cong R_1 \times R_2$ lets one take $\bigoplus_{j=1}^4 R e_j$ on one factor and $\bigoplus_{j=5}^8 R e_j$ on the other. (Moreover, over non-local domains such as $\mathbb{Z}[1/6]$, Lemma `\label{lema30}` only excludes $p_i(x) \in R^\times$ for $i \le 4$ rather than $p_i(x) \neq 0$.)
- **Counterexample (`ErrataCounterexamples.w2Full_rank4_leftIdeal_counterexample_prod`)**: Over $R = \mathbb{Q} \times \mathbb{Q}$ (`Invertible 2`, `Invertible 3`), $I = (1, 0) \cdot (\bigoplus_{j=1}^4 R e_j) \oplus (0, 1) \cdot (\bigoplus_{j=5}^8 R e_j)$ is a rank-4 free left ideal whose basis extends to a basis of $W(2)_R$, yet $I$ equals neither `w2FullSpan03 (ℚ × ℚ)` nor `w2FullSpan47 (ℚ × ℚ)`.
- **Repaired formalization**: `W2FullLeftIdeals.w2Full_dim4_leftIdeal_eq_span03_or_span47_field` (over fields of characteristic $\neq 2, 3$) and `w2Full_rank4_leftIdeal_eq_span03_or_span47_local` (over local rings for basis-extending rank-4 left ideals), yielding `w2FullAut_map_span03_eq_self` over arbitrary commutative rings with $2, 3 \in R^\times$ via localization at maximal ideals (`w2FullAutBaseChange`).

#### 1.9 Localization Proof Step in Lemma `\label{lema30p}` (`main.tex:1722–1730`) — Localizing at a nilpotent element collapses $R_r$
- **Compiled source statement**: Lemma `\label{lema30p}` itself (vanishing of coordinates $p_1, p_2, p_3, p_4$ on any rank-2 free left ideal $I \le W(2)_R$ when $\frac{1}{2}, \frac{1}{3} \in R$) is true; however, its proof assumes $r e_i \in I$ with $r \neq 0$, forms the localization $R_r$, and concludes $4 \le 2$ from $\dim_{R_r}(I_r) = 2$.
- **Discrepancy**: When $r \neq 0$ is nilpotent, $R_r = \{0\}$ (satisfying the invariant-basis-number-violating bound $4 \le 2$ trivially), so comparing ranks over $R_r$ does not deduce $r = 0$. (For $I \le W(2)_R$, nilpotent $r$ can instead be killed directly or the claim proved without localization.)
- **Counterexample (`ErrataCounterexamples.lema30p_localization_counterexample`)**: Over $R = \mathbb{Q}[X]/(X^2)$ (where $2, 3 \in R^\times$), $r = \bar{X} \neq 0$ yet `Subsingleton (Localization.Away xBar)`.
- **Repaired formalization**: `W2FullLeftIdeals.w2Full_rank2_leftIdeal_coord03_eq_zero` proves the lemma unconditionally over any commutative ring with $2, 3 \in R^\times$ without localizing at $r$, by combining $2, 3$-invertibility with the free-rank-2 determinant/annihilator argument (`I ⊆ w2FullSpan47 R`).

#### 1.10 Adapted Basis Ordering in Characteristic $2$ (`main.tex:1863, 1887, 1911` vs `1864`)
- **Compiled source statement**: Line 1863 defines $f_1 := e_5 + e_8$ and $f_2 := e_6 + e_7$, and lines 1887 and 1911 refer to the basis order $\{e_1, \dots, e_6, f_1, f_2\}$ when writing the matrix $\Omega_{t,x,v,u}$ (`\eqref{nlhba}`), whereas line 1864 writes $\{e_1, \dots, e_6, e_6 + e_7, e_5 + e_8\}$ (`\{e_1, \dots, e_6, f_2, f_1\}`).
- **Discrepancy**: Computing row matrices of $\Omega_{t,x,v,u}$ on `{e_1, …, e_6, f_1, f_2}` instead of `{e_1, …, e_6, f_2, f_1}` swaps columns/rows 7 and 8 (breaking `\eqref{nlhba}`, e.g. entry $(5, 8)$ vs $(5, 7)$).
- **Counterexample (`ErrataCounterexamples.w2Full_char2_swapped_basis_counterexample`)**: Over $\mathbb{F}_2$, $\theta = \text{\texttt{w2FullChar2Aut (ZMod 2) rfl 1 0 1 1}}$ has row matrix matching `\eqref{nlhba}` on `w2FullChar2NlBasis` (`{e_1, …, e_6, e_6+e_7, e_5+e_8}`), and strictly differing on the swapped basis `(f_1, f_2)`.
- **Repaired formalization**: `AutomorphismsW2FullChar2.w2FullChar2NlBasis` adopts the order `(e_1, …, e_6, e_6 + e_7, e_5 + e_8)` from line 1864, making `\eqref{nlhba}` and all group-law identities exact.

#### 1.11 Characteristic-3 Quotient $W(2)_R / I \cong W_2(R)$ and Table Typo (`main.tex:1980–2000`, line `1995`)
- **Compiled source statement**: In characteristic $3$ (`3R = 0`), sets $I = R(e_1 + e_5) \oplus R(e_3 + e_6)$, defines $f_i = e_i + I$ ($i=1..4$), $f_5 = e_8 + I$, $f_6 = 2 e_7 + I$, prints a multiplication table with `f_5 f_1 = f_1` (line 1994) and `f_6 f_5 = 2 e_6` (line 1995), and concludes $W(2)_R / I \cong W_2(R)$ (line 1998).
- **Discrepancy**: In $W(2)_R$, $e_8 e_1 = 0 \notin e_1 + I$, so $f_5 f_1 = 0 \neq f_1$, whereas $f_6 f_5 = (2 e_7) e_8 + I = 2 e_7 + I = f_6$ (so `2 e_6` at line 1995 is a typo for $2 e_7 + I = f_6$). More fundamentally, $W(2)/I$ is not isomorphic to $W_2$: in $\mathbb{F}_3$, $W(2)^2 = W(2)$ so $(W(2)/I)^2 = W(2)/I$ has dimension $6$, whereas $W_2^2 = \mathrm{span}\{e_1, e_3, e_5, e_6\}$ has dimension $4$.
- **Counterexample (`ErrataCounterexamples.w2Full_char3_quotient_not_iso_w2`)**: Over $\mathbb{F}_3$, proves (1) $e_8 e_1 = 0$ and $e_1 \notin I_3$, (2) $(2 e_7) e_8 = 2 e_7$ (refuting `2 e_6` at line 1995), and (3) no $\mathbb{F}_3$-linear isomorphism `(W2Full (ZMod 3) ⧸ w2FullChar3Ideal (ZMod 3)) ≃ₗ W2 (ZMod 3)` preserves multiplication.
- **Repaired formalization**: `AutomorphismsW2FullChar3` proves Theorem `\eqref{frogopro}` (`w2Full_char3_aut_eq` and `autFunctorW2FullIsoChar3`) directly from trace invariance (`LinearMap.trace L_w = -w_8`), left annihilator invariance, and trace-radical invariance of $I_3 = \mathcal{M}(W(2))^\perp W(2)$ without passing through $W(2)/I_3 \cong W_2$.

---

### 2. Minor Typographical, Sign, and Notational Slips Verified in Compiled TeX

These localized slips do not affect the truth of the surrounding theorems and are corrected automatically in the Lean statements/proofs:

- **`main.tex:585`**: In Case (B) of $S_2$ automorphisms, the composition formula writes `w_2(\lambda, \mu) w(\lambda', \mu') = w(\lambda\lambda', \mu + \lambda\mu')` instead of `w_2(\lambda', \mu')` and `w_2(\lambda\lambda', \mu + \lambda\mu')` (proved accurately in `AutomorphismsS2Char23.s2AutMatB_mul`).
- **`main.tex:591`**: Case (C) writes `f(e_1)^2 = f(e_1)^2` instead of `f(e_1)^2 = -f(e_1)` (from `e_1^2 = -e_1`).
- **`main.tex:650`**: Refers to `"Proposition \ref{analuf}"` for `Theorem \ref{analuf}`.
- **`main.tex:1695, 1742`**: In evaluating $\Lambda_2$ (defined at `main.tex:1595` with an overall factor of $-4$), the displays omit the factor of $-4$ on both sides: line `1695` writes $\Lambda_2(e_1) = 3$ and $\Lambda_2(\theta(e_1)) = 12\lambda_5^2$ (true values $-12$ and $-48\lambda_5^2$, still giving $\lambda_5^2 = 1/4$ since $\frac{1}{2} \in R$), and line `1742` writes $-15 = \Lambda_2(e_5) = \Lambda_2(\theta(e_5)) = 12\mu_5^2 - 18\mu_5 - 9$ (true values $60$ and $-4(12\mu_5^2 - 18\mu_5 - 9)$, still giving $2\mu_5^2 - 3\mu_5 + 1 = 0$).
- **`main.tex:1705`**: Writes `3 \mu_6 \mu_5 = \mu_7 \mu_5` from `-(3 \mu_6 + \mu_7)\mu_5 = 0` (the negative sign gives `3 \mu_6 \mu_5 = -\mu_7 \mu_5`, which still yields $\mu_6 \mu_5 = \mu_7 \mu_5 = 0$ together with $\mu_6 \mu_5 = \mu_7 \mu_5$ since $\frac{1}{2}, \frac{1}{3} \in R$); `W2FullLeftIdeals.lean` verifies the exact coefficients directly.
- **`main.tex:1756`**: Writes `\lambda_5 \theta(e_6) = 0` to deduce $\lambda_5 = 0$, omitting the step applying $\theta^{-1}$ to obtain $\lambda_5 e_6 = 0$.
- **`main.tex:1770`**: Writes `(\text{because } \lambda_6 = 0)` as the reason for $\delta_5 = 0$; the actual reason is $\lambda_6 \in R^\times$ (since $\theta(e_6) = \lambda_6 e_6$ and $\theta$ is bijective), so $2 \delta_5 \lambda_6 = 0$ implies $\delta_5 = 0$.
- **`main.tex:1940`**: Writes `(g_2 g_1)(g_2' g_1') = [g_2 \rho(g_1)(g_2')](g_1 g_1')` right after `\Omega_{t,x,v,u} = \Omega_{t,x,1,0}\Omega_{1,0,v,u}` (which orders the factors as $g_1 g_2$ with $\rho(g_1)(g_2') = g_1 g_2' g_1^{-1}$); `AutomorphismsW2FullChar2.w2FullChar2AutEquivSemidirectProd` verifies the exact semidirect product multiplication law.
- **`main.tex:2030, 2034`**: Both displays contain a spurious trailing `x_2` after `(e_3 + e_6)`; the expanded expressions on lines `2031` and `2035` drop the trailing `x_2` and match the automorphism equations.
- **`main.tex:2074–2075`**: Writes `M_{a,b,c,d}` while referencing `M_{a,b,c,k}` from `\eqref{frogopro}` (`2054`) and mixes `d` and `k` in `M_{a,b,c,d}^{-1} = M_{1/a, 1/b, -c/a, -k/b}` (matching `AutomorphismsW2FullChar3.w2FullChar3AutMat_mul_inv` with $d = k$).
