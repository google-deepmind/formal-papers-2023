# An Axiomatization of Matroids and Oriented Matroids as Conditional Independence Models (`arXiv:2303.06668`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Xiangying Chen, *An Axiomatization of Matroids and Oriented Matroids as Conditional Independence Models* (`matroidci.tex`), placed in `namespace Papers.arxiv_2303_06668` and proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All entries below document statement or proof discrepancies in `matroidci.tex` (`arXiv:2303.06668`, published in *SIAM Journal on Discrete Mathematics*, DOI `10.1137/23m1558653`, CC BY 4.0) encountered during formalization, together with compiling counterexamples and repaired formalizations.

### 1. Implicit Looplessness Hypothesis in the Matroid CI Cryptomorphism (Section 2, lines 97–105)

- **Source location**: `matroidci.tex`, Section 2, lines 97–105 (Theorem 1).
- **Note**: Line 104 states that the correspondence between matroids and CI-structures satisfying `(MCI)` and `(SG)` is one-to-one, omitting the "loopless" restriction stated in line 98. As remarked earlier at lines 94–95, replacing a loop by a coloop translates the base polytope without changing its normal fan or CI-structure, so distinct matroids with loops can induce identical CI-structures.
- **Formalization and counterexample** (`Papers/arxiv-2303.06668/MatroidCI.lean`):
  - `exists_ne_matroid_matroidCI_eq` witnesses non-injectivity on `Fin 1`: `Matroid.unif 0 1 ≠ Matroid.unif 1 1 ∧ matroidCI (Matroid.unif 0 1) = matroidCI (Matroid.unif 1 1)`.
  - `existsUnique_loopless_matroid_matroidCI_eq` and `matroidCIBijection` establish the exact bijection on finite `[M.Loopless]` matroids (while `matroidCI_eq_of_loop_coloop_delete_eq` in `DependenceEquiv.lean` captures the general loop/coloop correspondence).

### 2. Minor Computations in the Proof of Non-Finite Forbidden Minors (Section 2, line 214)

- **Source location**: `matroidci.tex`, Section 2, lines 213–215 (Proof of forbidden-minors Theorem).
- **Note**: For $m \ge 4$, line 214 defines $\mathcal{G}_m := \mathcal{A}_m \setminus \{ (12|), (ij|K) : ijK = [m] \}$ and identifies it with the semimatroid of the rank-function sum of $U_{1,2} \oplus U_{m-2,m-2}$ and $U_{m-1,m}$, writing that all single-element deletions and contractions match `[[U_{m-1}]]`, `[[U_{1,2} \oplus U_{m-3,m-3}]]`, and `[[U_{m-2,m-1}]]`. In fact:
  1. The verbatim set difference $\mathcal{G}_4$ on `Fin 4` is not a semigraphoid (since $(02|\emptyset), (01|\{2\}) \in \mathcal{G}_4$ while $(01|\emptyset) \notin \mathcal{G}_4$), and deleting element `3` yields a non-matroidal CI-structure.
  2. The rank-function sum $\tilde{\mathcal{G}}_4$ of $U_{1,2} \oplus U_{2,2}$ and $U_{3,4}$ also omits $(01|\{2\})$, so contracting element `2` violates `(MCI)`.
  The theorem itself remains true because the canonical uniform intersection family $\mathcal{H}_m := [[U_{1,m}]] \cap [[U_{m-1,m}]]$ ($m \ge 3$) is non-matroidal while every proper minor is a matroidal CI-structure.
- **Formalization and counterexamples** (`Papers/arxiv-2303.06668/ForbiddenMinors.lean`):
  - `erratum_verbatim_Gm_not_semiGraphoid` proves `¬ verbatimGm4.IsSemiGraphoid ∧ ¬ (verbatimGm4.delete {3}).IsMatroidCI`.
  - `erratum_sumOfRanks_Gm_contract_not_matroidCI` proves `¬ (sumOfRanksGm4.contract {2}).IsMatroidCI`.
  - `unifCapCI` proves `not_satisfiesMCI_unifCapCI`, `reindex_delete_unifCapCI`, `reindex_contract_unifCapCI`, `isMatroidCI_proper_minor_unifCapCI`, and the target theorem `not_finite_forbidden_minors_matroidCI`.

### 3. Implicit Looplessness Hypothesis in the Oriented Matroid CI Cryptomorphism (Section 3, line 256)

- **Source location**: `matroidci.tex`, Section 3, line 256 (Theorem 6).
- **Note**: Line 256 states that the oriented matroid $\mathcal{M}$ is determined uniquely from $\sigma_\mathcal{M}$. Just as in the unoriented case, adding or deleting loops does not change $\sigma_\mathcal{M}$, so uniqueness requires restricting to oriented matroids with loopless underlying matroid.
- **Formalization and counterexample** (`Papers/arxiv-2303.06668/OrientedMatroidCI.lean`):
  - `exists_ne_orientedMatroid_orientedCI_eq` constructs distinct oriented matroids `ℳ₀` (`U_{0,1}`, signed circuits `±{0}`) and `ℳ₁` (`U_{1,1}`, empty circuits) on `Fin 1` satisfying `orientedCI ℳ₀ = orientedCI ℳ₁`.
  - `existsUnique_loopless_orientedMatroid_orientedCI_eq` and `orientedMatroidCIBijection` establish uniqueness and bijection under `ℳ.underlyingMatroid.Loopless`.

### 4. Insufficiency of `(OCI1)–(OCI5)` Without the 4-Element Grassmann–Plücker Condition `(OCI6)` (Section 3, lines 244–261 and line 317)

- **Source location**: `matroidci.tex`, Section 3, Theorem at lines 244–261 and Case 3 of its proof at line 317.
- **Note**: In Case 3 of the proof (line 317), the relations $Z(g) = Y(g) = -\sigma(eg \mid \underline{Y} \setminus eg)$ and $Z(f) = X(f) = \sigma(ef \mid \underline{X} \setminus ef)$ yield $\sigma(eg \mid \underline{Y} \setminus eg) = -Z(g)$ and $\sigma(ef \mid \underline{X} \setminus ef) = Z(f)$, so $-\sigma(eg \mid \underline{Y} \setminus eg)\sigma(ef \mid \underline{X} \setminus ef) = +Z(f)Z(g)$ rather than $-Z(f)Z(g)$. Consequently, `(OCI1)–(OCI5)` alone do not rule out sign configurations on rank-2 4-element minors where all three Grassmann–Plücker cross-products are negative.
- **Formalization, counterexample, and repair** (`Papers/arxiv-2303.06668/OrientedMatroidCI.lean`):
  - `erratum_exists_isOrientedMatroidCI_not_orientedCI` constructs `badOCI4` on `Fin 4` (whose zero-support matroid is $U_{2,4}$), proving `badOCI4.IsOrientedMatroidCI` (`(OCI1)–(OCI5)` hold) yet `¬ ∃ ℳ : OrientedMatroid (Fin 4), orientedCI ℳ = badOCI4`.
  - `SatisfiesOCI6` adds the missing 4-element Grassmann–Plücker CI condition (at least one of the three pairwise conditioning cross-products is $\ge 0$), forming `IsFullOrientedMatroidCI` (`(OCI1)–(OCI6)`). `isFullOrientedMatroidCI_orientedCI`, `orientedMatroidOfCI`, `existsUnique_loopless_orientedMatroid_orientedCI_eq`, and `orientedMatroidCIBijection` prove the exact equivalence under `(OCI1)–(OCI6)`.

### 5. Missing Rank-2 Vanishing Guard in the Chirotope Formula (Section 3, lines 324–333)

- **Source location**: `matroidci.tex`, Section 3, Proposition and proof at lines 324–333.
- **Note**: The Proposition defines $\sigma_\mathcal{M}(ij|K) = -\chi(i, b_1, \dots, b_s, a_1, \dots, a_{r-s-1})\chi(j, b_1, \dots, b_s, a_1, \dots, a_{r-s-1})$ whenever there is an extension $a_1 \cdots a_{r-s-1} \subseteq [n] \setminus ijK$ with $\chi(i, b, a) \neq 0$, and $0$ otherwise. However, when $(ij|K) \in [[\underline{\mathcal{M}}]]$ with $r(ijK) = r(K) + 2$, an extension $a$ satisfying $\chi(i, b, a) \neq 0$ can simultaneously satisfy $\chi(j, b, a) \neq 0$, making the raw formula return $\pm 1$ even though $\sigma_\mathcal{M}(ij|K) = 0$.
- **Formalization, counterexample, and repairs** (`Papers/arxiv-2303.06668/ChirotopeCI.lean`):
  - `erratum_chirotope_raw_formula_triangle` proves on `OrientedMatroid.triangleChirotope` ($U_{2,3}$) that `(orientedCI (chirotopeOrientedMatroid triangleChirotope)).eval 0 1 ∅ = 0` while the unguarded formula gives `(chirotopeRawCI triangleChirotope).eval 0 1 ∅ = 1`.
  - `chirotopeRawCI_eval_eq_orientedCI_of_rk_le` proves exact agreement of `chirotopeRawCI χ` with `orientedCI (chirotopeOrientedMatroid χ)` under the sharp rank hypothesis `rk(ijK) ≤ rk(K) + 1`.
  - `chirotopeCI_eq_orientedCI` establishes `chirotopeCI χ = orientedCI (chirotopeOrientedMatroid χ)` unconditionally by adding the pure-chirotope guard `¬ ∃ c, χ(i, j, b, c) ≠ 0` (`exists_prependTwo_ne_zero_iff_rk_eq_add_two`).

### 6. Conditioning Set Typo in Proof of Claim 3 (Section 4, line 360)

- **Source location**: `matroidci.tex`, Section 4, Proof of Proposition, Claim 3 (line 360).
- **Note**: Line 360 writes "By applying (MCI) we get $i\indep \ell |j $ and $j\indep \ell |j $ from $i\depend j|$", where `$j\indep \ell |j$` repeats `j` in the conditioning set and is a typographical slip for `$j\indep \ell |i$`.
- **Formalization** (`Papers/arxiv-2303.06668/GaussoidDirectSum.lean`): `gaussoid_claim3` derives `𝒢.Indep j l {i}` from `(MCI)` and applies `SatisfiesInt` to `𝒢.Indep i l {j}` and `𝒢.Indep l j {i}` to obtain `𝒢.Indep i l ∅`.

## Source & Attribution

- **Title**: *An Axiomatization of Matroids and Oriented Matroids as Conditional Independence Models*
- **Author(s)**: Xiangying Chen
- **Copyright**: Copyright © 2024 Xiangying Chen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06668 (`arXiv:2303.06668v1`); DOI: https://doi.org/10.1137/23m1558653; SIAM Journal on Discrete Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification Summary

Every compiled mathematical definition, construction, lemma, proposition, and theorem in `matroidci.tex` (Sections 1–4) is formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiomatized theorems or open-conjecture assumptions. Five source-statement discrepancies discovered during formalization (omitted looplessness in the matroid and oriented-matroid uniqueness claims, a minor-computation discrepancy in the non-finite forbidden-minors proof, insufficiency of `(OCI1)–(OCI5)` alone in rank-2/4-element Grassmann–Plücker configurations, and the rank-2 vanishing guard in the chirotope CI formula) plus one typographical conditioning-index slip in Claim 3 are documented with compiling counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Contents & Source Correspondence |
|:--- |:--- |
| [`Papers/arxiv_2303_06668/`](Papers/arxiv_2303_06668/) | Root export importing all twelve modules below. |
| [`CIStructure.lean`](Papers/arxiv_2303_06668/CIStructure.lean) | Elementary CI-statements `CIStatement`, `ciStatements`, `CIStructure`, `(SG)` (`IsSemiGraphoid`), `(MCI)` (`SatisfiesMCI`), `matroidCI`, minor operations (`delete`, `contract`, `dual`, `disjointSum`, `IsMinor`), and compatibility with matroid operations (Sections 1–2). |
| [`MatroidCI.lean`](Papers/arxiv_2303_06668/MatroidCI.lean) | Recursive rank reconstruction (`recRank`, `isMatroidRankOn_recRank`, `matroidOfCI`), cryptomorphism bijection (`exists_loopless_matroid_matroidCI_eq_iff`, `existsUnique_loopless_matroid_matroidCI_eq`, `matroidCIBijection`), `exists_ne_matroid_matroidCI_eq`, independent-set recovery `matroid_indep_iff_ciStatements_subset`, `matus_matroidCI_iff`, and CI operation identities (Section 2). |
| [`DependenceEquiv.lean`](Papers/arxiv_2303_06668/DependenceEquiv.lean) | Circuit characterization `matroidCI_dep_iff_circuits`, Euclidean base polytope `euclideanBasePolytope`, loop/coloop translation invariance (`euclideanBasePolytope_loop_coloop_translate`, `matroidCI_eq_of_loop_coloop_delete_eq`), and 6-way equivalence `matroidCI_dep_tfae_six` (Section 2). |
| [`DependenceWallEquiv.lean`](Papers/arxiv_2303_06668/DependenceWallEquiv.lean) | Permutohedral walls `permutohedralWall`, `IsPermutohedralWall`, base-polytope normal-fan walls `IsNormalFanWall`, full 7-way `List.TFAE` `matroidCI_dep_tfae`, and `U_{2,4}` witness `unif_two_four_dep_witness` (Sections 1–2). |
| [`ForbiddenMinors.lean`](Papers/arxiv_2303_06668/ForbiddenMinors.lean) | Ground-set reindexing `CIStructure.reindexGround`, CI-isomorphism `CIStructure.IsIso`, minor containment `CIStructure.HasIsoMinor`, `unifCapCI` (`[[U_{1,m}]] ∩ [[U_{m-1,m}]]`), `not_finite_forbidden_minors_matroidCI`, and `erratum_verbatim_Gm_not_semiGraphoid` / `erratum_sumOfRanks_Gm_contract_not_matroidCI` (Section 2). |
| [`GaussianCI.lean`](Papers/arxiv_2303_06668/GaussianCI.lean) | Gaussoid axioms `(Int)`, `(Comp)`, `(WT)` (`IsGaussoid`), Gaussian CI-structure `gaussianCI`, equivalence with `ProbabilityTheory.multivariateGaussian` conditional independence, covariance witnesses for `U_{1,1}` and `U_{1,2}`, and block-diagonal Gaussian additivity `gaussianCI_fromBlocks_zero` (Section 4). |
| [`GaussoidDirectSum.lean`](Papers/arxiv_2303_06668/GaussoidDirectSum.lean) | Claims 1–3 (`gaussoid_claim1`, `gaussoid_claim2`, `gaussoid_claim3`), conditioning-set invariance `gaussoid_indep_iff_indep_of_finite`, direct-sum closure `CIStructure.IsGaussoid.disjointSum`, and matroid isomorphism/embedding invariance (Section 4). |
| [`GaussoidMatroid.lean`](Papers/arxiv_2303_06668/GaussoidMatroid.lean) | Direct sum `u11u12DirectSum` (`U_{1,1}^{⊕ m₁} ⊕ U_{1,2}^{⊕ m₂}`), gaussoid matroid classification `matroidCI_isGaussoid_iff`, connected-matroid corollary `not_isGaussoid_matroidCI_of_connected` (`n ≥ 3`), and 3-element witnesses (`unif_two_three_not_isGaussoid`, `u11u12DirectSum_one_one_isGaussoid`) (Section 4). |
| [`OrientedMatroid.lean`](Papers/arxiv_2303_06668/OrientedMatroid.lean) | Signed subsets `SignedSet`, `(OC0)–(OC3)` (`IsSignedCircuitFamily`), strong elimination `(OC3')` (`SatisfiesStrongElim`), `OrientedMatroid`, `underlyingMatroid`, circuit signatures, and modular-pair elimination (`modularElim_unique`, `isSignedCircuitFamily_of_satisfiesModularElim`) (Section 3). |
| [`ChirotopeCircuits.lean`](Papers/arxiv_2303_06668/ChirotopeCircuits.lean) | Chirotope underlying matroid `chirotopeMatroid`, signed circuits `chirotopeCircuits`, `chirotopeOrientedMatroid`, and sign-product identity `chirotopeOrientedMatroid_sign_mul` (Section 3). |
| [`OrientedMatroidCI.lean`](Papers/arxiv_2303_06668/OrientedMatroidCI.lean) | Oriented CI-structures `OrientedCIStructure`, `orientedCI` (`σ_ℳ`), well-definedness `orientedMatroid_circuit_sign_mul_eq`, `(OCI1)–(OCI6)` (`IsOrientedMatroidCI`, `SatisfiesOCI6`, `IsFullOrientedMatroidCI`), `orientedMatroidOfCI`, `orientedMatroidCIBijection`, and Section 3 counterexamples (`exists_ne_orientedMatroid_orientedCI_eq`, `erratum_exists_isOrientedMatroidCI_not_orientedCI`) (Section 3). |
| [`ChirotopeCI.lean`](Papers/arxiv_2303_06668/ChirotopeCI.lean) | Extension tuples `appendBasisExt` / `appendBasisExtTwo`, raw chirotope formula `chirotopeRawCI`, rank-guarded theorem `chirotopeRawCI_eval_eq_orientedCI_of_rk_le`, unconditional pure-chirotope identity `chirotopeCI_eq_orientedCI`, and `U_{2,3}` witnesses (`erratum_chirotope_raw_formula_triangle`, `triangleChirotope_orientedCI_eval_zero_one_two`) (Section 3). |

## Canonical Upstream Carriers Used

All results are stated over shared `Mathlib` and `PaperLib` types:
- `Matroid α`, `Matroid.rk`, `Matroid.IsCircuit`, `Matroid.IsCocircuit`, `Matroid.IsHyperplane`, `Matroid.IsSeparator`, `Matroid.Connected`, `Matroid.Loopless`, `Matroid.unif`, `Matroid.ofSubmodularRank`, `Matroid.IsMatroidRankOn`, `Matroid.partitionMatroid`, `Matroid.disjointSum`, `Matroid.mapEmbedding`, `Matroid.mapEquiv`, `Matroid.Iso`, and `Matroid.basePolytope` (`PaperLib.Combinatorics.Matroid.{Rank,Flat,Intersection,BasisExchange,Connectivity,BasePolytope}`).
- `Convex.supportFaceSet`, `Convex.normalCone`, `Convex.IsFace`, and `Convex.IsPolytope` (`PaperLib.Geometry.Convex.Polytope.NormalCone`) in `EuclideanSpace ℝ α`.
- `OrientedMatroid.Chirotope`, `OrientedMatroid.prependTwo`, and `OrientedMatroid.triangleChirotope` (`PaperLib.Combinatorics.OrientedMatroid.Chirotope`).
- `ProbabilityTheory.IsSemiGraphoid` and `ProbabilityTheory.condIndepFun_eval_multivariateGaussian_iff_prec_eq_zero` (`PaperLib.Probability.GraphicalModel.{Graphoid,Gaussian}`).
- `SignType` and `Sym2 α`.
