# Formalization of *Embeddings and hyperplanes of the Lie incidence geometry $A_{n,\{1,n\}}(\mathbb{F})$* (`arXiv:2306.17079v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Antonio Pasini's paper *Embeddings and hyperplanes of the Lie incidence geometry $A_{n,\{1,n\}}(\mathbb{F})$* (title in `main.tex`: *Embeddings and hyperplanes of the Lie geometry $A_{n,\{1,n\}}(\mathbb{F})$*, `arXiv:2306.17079v2`).

All definitions, intermediate lemmas, propositions, main theorems, corollaries, open-conjecture predicates and implications, sharp repairs, and counterexample witnesses are formalized in `namespace Papers.arxiv_2306_17079` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms. Five source statement discrepancies requiring small-field, maximality, or characteristic hypotheses are documented in [Formalization Notes](#formalization-notes) together with formal counterexample witnesses and sharp repairs.

## Source & Attribution

- **Title**: *Embeddings and hyperplanes of the Lie incidence geometry $A_{n,\{1,n\}}(\mathbb{F})$* (compiled title in `main.tex`: *Embeddings and hyperplanes of the Lie geometry $A_{n,\{1,n\}}(\mathbb{F})$*)
- **Author(s)**: Antonio Pasini
- **Copyright**: Copyright © 2023 Antonio Pasini (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17079 (`arXiv:2306.17079v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axioms**: Every theorem and counterexample in `Papers.arxiv_2306_17079` uses only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- **Universe generality**: `PointHyperplaneFlag n F` lives in `Type u` when `F : Type u`. Relative and absolute universality, as well as the paper's three open conjectures (Conjecture 1.3, Conjecture 1.4, Conjecture 6.3), are defined over `Type u` and bridged in `ConjectureImplications.lean` to arbitrary division-ring and module universes via universe-shrinking (`exists_embeddingIso_type_u`) and `ULift` transport (`exists_embeddingIso_ulift`).
- **Open conjectures**: Conjectures 1.3, 1.4, and 6.3 are represented as explicit `Prop` definitions (`NaturalEmbeddingAbsolutelyUniversalConjecture`, `UnifiedEmbeddingRelativelyUniversalConjecture`, `PolarizedEmbeddingsClassificationConjecture`) rather than axioms; the deduction Conjecture 6.3 → Conjecture 1.4 is proved unconditionally under standard Lean axioms (`unifiedRelUnivConjecture_of_polarized` and `isRelUnivUniv_unified_of_polarized`).
- **Statement repairs**: Five auxiliary statements/remarks in `arXiv:2306.17079v2` omit edge-case hypotheses (the weight remark for $\mathbb{F}_4$, maximality of geometric hyperplanes on $(2, \mathbb{F}_2)$ affecting Proposition 1.5 and Proposition 2.3/Remark 4, and $\mathrm{char}(\mathbb{F}) \neq 2$ for the converse of Lemma 6.1). All five are witnessed by formal counterexamples and repaired sharply; see [Formalization Notes](#formalization-notes).

## Module Map

Root import module: `Papers.arxiv_2306_17079` (`Papers/arxiv_2306_17079/`).

| Module | Contents |
| :--- | :--- |
| `PointLineGeometries.lean` | Connected point-line geometries, collinearity graph, complete subspace lattice, Shult's connected-complement maximality criterion, induced subspace geometries, generating rank, projective hyperplanes, `ProjEmbedding`, `ProjSpaceHom`, `EmbeddingHom`, uniqueness & surjectivity of morphisms. |
| `PointLineEmbeddings.lean` | Covering preorder `Covers`, isomorphism `EmbeddingIso`, `IsRelativelyUniversal`, `IsRelativelyUniversalUniv`, `IsAbsolutelyUniversal`, Propositions 1.1–1.2, quotient embeddings `DefinesQuotient` / `quotient`, Propositions 2.2–2.3, induced subspace embeddings. |
| `SemiPolynomials.lean` | `AutModule`, `AutPosMonoid`, congruence quotient `AutQuotMonoid`, minimal representative weight `autQuotWeight`, finite-field bound `autQuotWeight_lt_card`, $(\mathbb{F}_4, k = 2)$ weight witness, `SemiMonomial`, `SemiPolynomial`, Identity Principle (Theorem 2.1). |
| `FlagGeometry.lean` | Lie point-hyperplane flag geometry `lieFlagGeometry` ($A_{n,\{1,n\}}(\mathbb{F})$ for $n \ge 2$), exact distances `0..3` and diameter `3`, classification of maximal singular subspaces, quasi-singular and singular hyperplanes (maximal, connected for all $n \ge 2$). |
| `FlagHyperplanes.lean` | Connected-complement maximality of geometric hyperplanes under `3 ≤ n ∨ ∃ c : F, c ≠ 0 ∧ c ≠ 1` (or nontrivial `Aut(F)`), Proposition 1.5, and the 9-flag non-maximal geometric hyperplane on `(2, ZMod 2)`. |
| `MatrixCore.lean` | Coordinatewise twists `vecMap`, rank-1 pure tensors `rankOneMatrix`, `tracelessSubmodule` ($M_{n+1}^0(\mathbb{F})$), saturation form `saturationForm` and orthogonality `matrixPerp`, Propositions 3.1–3.2, and Proposition 4.1 for $n \ge 3$ (Lemmas 4.2–4.4). |
| `MatrixSkeleton.lean` | Skeleton decomposition `MatrixSkeleton` ($M = R\Delta_M + D_M$, $N = R\Delta_N + D_N$) for `n = 2`, column proportionality `ColProp`, and rank-one rigidity when `R = 0` or two columns of `R` vanish (Subsection 4.2.1). |
| `MatrixColumns.lean` | Column rescaling, Lemmas 4.5–4.8, and full completion of Proposition 4.1 for all $n \ge 2$ and all fields $\mathbb{F}$. |
| `TwistedEmbeddings.lean` | Construction of `naturalEmbedding` ($\varepsilon_{\mathrm{nat}}$), `twistedEmbedding` ($\varepsilon_\sigma$ for $\sigma \ne \mathrm{id}$), and `unifiedEmbedding` ($\{\varepsilon_\sigma\}_{\sigma \in \mathrm{Aut}(\mathbb{F})}$), projective dimensions, and rank-one image characterizations. |
| `MatrixHyperplanes.lean` | Matrix hyperplanes $\mathcal{H}_{M,\sigma}$, characterization of hyperplanes arising from `unifiedEmbedding`, Proposition 3.3, Theorem 1.6(1), existence of non-quasi-singular arising hyperplanes, and `(2, ZMod 2)` counterexamples for Propositions 1.5, 2.3, and Remark 4. |
| `UniversalEmbeddings.lean` | Theorem 1.6, Corollary 1.7, `ArisesWithin` relative hyperplanes, Section 5 Lemmas 5.1–5.3, Theorem 1.8, Corollary 1.9, and joint non-vacuity witnesses on `GaloisField 2 2` and `ℂ`. |
| `QuotientEmbeddings.lean` | Lemma 6.1, `(2, ZMod 2)` / char-2 counterexample and `char ≠ 2` converse, `[I]`-quotient existence, polarized embeddings, Theorem 6.2, Remark 4, and definitions of Conjectures 1.3, 1.4, and 6.3. |
| `ConjectureImplications.lean` | Semilinear transport `ProjEmbedding.mapSemilinear`, universe shrinking `exists_embeddingIso_type_u`, `ULift` transport `exists_embeddingIso_ulift`, universe-independence theorems for universality and Conjectures 1.3/1.4/6.3, and the Section 6 proof that Conjecture 6.3 implies Conjecture 1.4 (`unifiedRelUnivConjecture_of_polarized`). |

## Source Correspondence Summary

All public declarations live in `namespace Papers.arxiv_2306_17079`:

- **Section 1.1**: `PointHyperplaneFlag`, `lieFlagGeometry`, `diam_lieFlagGeometry_eq_three`, `isMaximalSingularSubspace_iff`, `naturalEmbedding`, `twistedEmbedding`, `projDim_twistedEmbedding_eq_add_one`, `quasiSingularHyperplane`, `IsQuasiSingularHyperplane`, `IsSingularHyperplane`, `isMaximalSubspace_quasiSingularHyperplane`.
- **Section 1.2 & Section 2.3**: `PointLineGeometry`, `ProjEmbedding`, `ProjSpaceHom`, `EmbeddingHom`, `Covers`, `EmbeddingIso`, `IsRelativelyUniversal`, `IsRelativelyUniversalUniv`, `IsAbsolutelyUniversal`, `IsAbsolutelyUniversalUniv`, Proposition 1.1 (`ProjEmbedding.arisesFrom_or_span_eq_top_of_isMaximalSubspace`), Proposition 1.2 (`ProjEmbedding.isRelativelyUniversal_of_vectorRank_eq_generatingRank`), `ProjEmbedding.DefinesQuotient` / `ProjEmbedding.quotient`, Proposition 2.2 (`ProjEmbedding.arisesFrom_of_quotient_arisesFrom_of_isMaximalSubspace`), Proposition 2.3 (`ProjEmbedding.arisesFrom_quotient_iff_of_isMaximalSubspace`, unconditional `ProjEmbedding.arisesFrom_quotient_iff`).
- **Section 1.3 (Proposition 1.5 & Maximality)**: `isMaximalSubspace_of_isGeometricHyperplane`, `arisesFrom_iff_exists_isProjHyperplane_preimage` (both also proved under `[Nontrivial (F ≃+* F)]`), counterexample `fanoCounterexampleHyperplane` / `exists_projHyperplane_preimage_not_arisesFrom_naturalEmbedding`.
- **Section 1.4 & Section 5**:
  - **Theorem 1.6**: `arisesFrom_unifiedEmbedding_classification` (parts (1) & (2)).
  - **Corollary 1.7**: `not_embeddingIso_unifiedEmbedding_of_ne`, `not_embeddingIso_naturalEmbedding_twistedEmbedding`, `not_embeddingIso_twistedEmbedding_of_ne`.
  - **Lemmas 5.1–5.3**: `isGeometricHyperplane_inter_singularHyperplane`, `isMaximalSubspace_inter_singularHyperplane`, `exists_hyperplane_inter_singular_of_aut`, `exists_hyperplane_zorn_of_ne`.
  - **Theorem 1.8 & Corollary 1.9**: `not_covers_both_unifiedEmbedding`, `not_covers_unifiedEmbedding_of_ne`, `not_isAbsolutelyUniversal_of_nontrivial_aut`.
- **Section 2.2**: `AutModule`, `AutPosMonoid`, `AutQuotMonoid`, `autQuotWeight`, `autQuotWeight_lt_card`, `SemiMonomial`, `SemiPolynomial`, **Theorem 2.1**: `SemiPolynomial.exists_eval_ne_zero`.
- **Section 3**: `saturationForm`, `matrixPerp`, **Proposition 3.1**: `matrixPerp_inf_tracelessSubmodule_eq_iff`, **Proposition 3.2**: `rankOneMatrix_mem_matrixPerp_iff`, **Proposition 3.3**: `matrixHyperplane_rankOneMatrix`.
- **Section 4**: **Proposition 4.1**: `rank_eq_one_of_twisted_perp_equiv` (via `MatrixCore.lean` Lemmas 4.2–4.4 for $n \ge 3$, `MatrixSkeleton.lean` for $n = 2$ with $R = O$ or two null columns, and `MatrixColumns.lean` Lemmas 4.5–4.8 for at most one null column).
- **Section 6**:
  - **Lemma 6.1**: `definesQuotient_of_forall_three_le_rank`, `forall_three_le_rank_of_definesQuotient_naturalEmbedding` (for `(2 : F) ≠ 0`), `definesQuotient_rankTwoTracelessCounterexample` (char-2 counterexample).
  - **Theorem 6.2**: `not_isPolarized_quotient_of_ne_refl`, `not_isPolarized_quotient_natural_of_not_mem`, `isPolarized_quotient_one_natural`, `eq_projectivization_span_one_of_isPolarized_quotient_natural`.
  - **Remark 4**: `arisesFrom_quotient_matrixHyperplane_iff`, `arisesFrom_quotient_one_natural_iff_singular`, counterexamples `exists_quotient_matrixHyperplane_saturationForm_zero_not_arisesFrom` and `exists_natural_quotient_saturationForm_zero_not_arisesFrom`.
  - **Conjectures 1.3, 1.4, 6.3 & Implication**: `NaturalEmbeddingAbsolutelyUniversalConjecture`, `UnifiedEmbeddingRelativelyUniversalConjecture`, `PolarizedEmbeddingsClassificationConjecture`, `unifiedRelUnivConjecture_of_polarized`, `isRelUnivUniv_unified_of_polarized`, plus non-vacuity witness `exists_polarized_not_embeddingIso_unified_zmod3`.

## Formalization Notes

All main theorems of Antonio Pasini, *Embeddings and hyperplanes of the Lie incidence geometry
$A_{n,\{1,n\}}(\mathbb{F})$* (`arXiv:2306.17079v2`) — Theorem 1.6, Corollary 1.7, Theorem 1.8,
Corollary 1.9, Theorem 2.1, Proposition 4.1, and Theorem 6.2 — hold under their stated hypotheses
(using the corrected form of Lemma 6.1 and Propositions 1.5 and 2.3 where applicable) and are proved
under standard Lean axioms. Five auxiliary statements and inline remarks in `main.tex`
(`arXiv:2306.17079v2`) require small-field, maximality, or characteristic hypotheses as documented
below, with formal counterexample witnesses and sharp repairs committed in
`Papers/arxiv_2306_17079/`.

### 1. Section 2.2 (`main.tex:248`) — Inline Weight Remark for Quotient Exponents

- **Source statement (`arXiv:2306.17079v2`, `main.tex:248`)**: The parenthetical example states
  that if $X \in \mathfrak{M}^{[+]}(\mathbb{F})$ contains $k \cdot \mathrm{id}_{\mathbb{F}}$ for
  $0 \le k < |\mathbb{F}|$, then $k = w(X)$.
- **Discrepancy**: Over $\mathbb{F}_4$ (`GaloisField 2 2`, cardinality $4$) with $k = 2 < 4$, the
  Frobenius automorphism $\varphi(t) = t^2$ satisfies $t^{2 \cdot \mathrm{id}} = t^{1 \cdot \varphi}$
  for every $t \in \mathbb{F}_4$, so $[2 \cdot \mathrm{id}_{\mathbb{F}_4}] = [1 \cdot \varphi]$ in
  $\mathfrak{M}^{[+]}(\mathbb{F}_4)$ has minimal weight $w([2 \cdot \mathrm{id}_{\mathbb{F}_4}]) = 1 < 2$.
- **Formal counterexample and repair (`SemiPolynomials.lean`)**:
  - Witness: `Papers.arxiv_2306_17079.exists_autQuotWeight_lt_id_coeff`.
  - Repair: $w([k \cdot \sigma]) = k$ holds unconditionally for $k \le 1$
    (`Papers.arxiv_2306_17079.autQuotWeight_single_of_le_one`), and the finite-field bound
    $w(X) < |\mathbb{F}|$ needed for the Identity Principle (`SemiPolynomial.exists_eval_ne_zero`,
    Theorem 2.1) holds unconditionally (`Papers.arxiv_2306_17079.autQuotWeight_lt_card`).

### 2. Section 1.3 (`main.tex:175`) — Maximality of Geometric Hyperplanes for $(n, \mathbb{F}) = (2, \mathbb{F}_2)$

- **Source statement (`arXiv:2306.17079v2`, `main.tex:175`)**: States without restriction on
  $(n, \mathbb{F})$ that all geometric hyperplanes of $A_{n,\{1,n\}}(\mathbb{F})$ are maximal
  subspaces (citing [Pas, Theorem 1.5]).
- **Discrepancy**: On $(n, \mathbb{F}) = (2, \mathbb{F}_2)$ (`ZMod 2`), the 9-flag subset
  $\mathcal{H}_{\mathrm{Fano}}$ cut out by $\alpha_1 x_2 + \alpha_2 x_0 = 0$ is a geometric
  hyperplane of $A_{2,\{1,2\}}(\mathbb{F}_2)$ that is strictly contained in the 15-flag
  quasi-singular hyperplane $\mathcal{H}_{a_0, A_0}$ with $a_0 = [0, 1, 1]^\top$ and
  $A_0 = \ker(x_2)$, hence is not a maximal subspace. Whenever $n \ge 3$ or $|\mathbb{F}| \ge 3$
  (including whenever $|\mathrm{Aut}(\mathbb{F})| > 1$), the claim holds.
- **Formal counterexample and repair (`FlagHyperplanes.lean`)**:
  - Counterexample: `Papers.arxiv_2306_17079.fanoCounterexampleHyperplane`,
    `Papers.arxiv_2306_17079.isGeometricHyperplane_fanoCounterexampleHyperplane`,
    `Papers.arxiv_2306_17079.not_isMaximalSubspace_fanoCounterexampleHyperplane`, and
    `Papers.arxiv_2306_17079.exists_isGeometricHyperplane_not_isMaximalSubspace_fano`.
  - Sharp repair: `Papers.arxiv_2306_17079.isMaximalSubspace_of_isGeometricHyperplane` (under
    `3 ≤ n ∨ ∃ c : F, c ≠ 0 ∧ c ≠ 1`) and
    `Papers.arxiv_2306_17079.isMaximalSubspace_of_isGeometricHyperplane_of_nontrivial_aut`
    (under `[Nontrivial (F ≃+* F)]`).

### 3. Section 1.3, Proposition 1.5 (`main.tex:177–179`) — Preimages of Projective Hyperplanes

- **Source statement (`arXiv:2306.17079v2`, `main.tex:177–179`)**: Claims that for every projective
  embedding $\varepsilon$ of $A_{n,\{1,n\}}(\mathbb{F})$, the hyperplanes arising from $\varepsilon$
  are precisely the $\varepsilon$-preimages of projective hyperplanes.
- **Discrepancy**: Proposition 1.5 relies on maximality of geometric hyperplanes (`main.tex:175`) and
  therefore also requires excluding $(n, \mathbb{F}) = (2, \mathbb{F}_2)$. For `naturalEmbedding 2
  le_rfl (ZMod 2)`, the projective hyperplane $(E_{1,2} + E_{2,0})^{\perp_f} \cap M_3^0(\mathbb{F}_2)$
  pulls back to `fanoCounterexampleHyperplane`, which does not arise from `naturalEmbedding 2 le_rfl
  (ZMod 2)` because its projective span is strictly contained in that hyperplane.
- **Formal counterexample and repair (`MatrixHyperplanes.lean`, `FlagHyperplanes.lean`)**:
  - Counterexample: `Papers.arxiv_2306_17079.not_arisesFrom_naturalEmbedding_fanoCounterexampleHyperplane`
    and `Papers.arxiv_2306_17079.exists_projHyperplane_preimage_not_arisesFrom_naturalEmbedding`.
  - Sharp repair: `Papers.arxiv_2306_17079.arisesFrom_iff_exists_isProjHyperplane_preimage`
    (under `3 ≤ n ∨ ∃ c : F, c ≠ 0 ∧ c ≠ 1`) and
    `Papers.arxiv_2306_17079.arisesFrom_iff_exists_isProjHyperplane_preimage_of_nontrivial_aut`.

### 4. Section 2.3.2, Proposition 2.3 (`main.tex:296–299`) and Remark 4 (`main.tex:655–658`)

- **Source statements (`arXiv:2306.17079v2`, `main.tex:296–298`, `655–658`)**: Proposition 2.3
  states unconditionally that for a quotient-defining subspace $K$ of $\varepsilon$, a hyperplane
  $\mathcal{H}$ of $\Gamma$ arises from $\varepsilon/K$ if and only if $\mathcal{H}$ arises
  from $\varepsilon$ and $K \le \langle \varepsilon(\mathcal{H}) \rangle$. Remark 4 (Sentence 1)
  deduces that for non-null matrices $M$ and $N$ (with $\varepsilon_\sigma/[M]$ defined, and
  $N \notin \langle I \rangle$ when $\sigma = \mathrm{id}_{\mathbb{F}}$), the hyperplane
  $\mathcal{H}_{N,\sigma}$ arises from $\varepsilon_\sigma/[M]$ if and only if $N \perp_f M$.
- **Discrepancy**: The `"if"` direction of Proposition 2.3 holds unconditionally
  (`ProjEmbedding.arisesFrom_quotient_of_arisesFrom_of_le`), and the `"only if"` direction invokes
  Proposition 2.2, which assumes $\mathcal{H}$ is a maximal subspace of $\Gamma$. On
  $(2, \mathbb{F}_2)$ with $\varepsilon = \varepsilon_{\mathrm{nat}}$ and
  $K = [E_{0,0} + E_{0,1} + E_{1,0} + E_{2,2}]$ (`fanoQuotientMatrix`), the non-maximal geometric
  hyperplane `fanoCounterexampleHyperplane` arises from $\varepsilon_{\mathrm{nat}}/K$ without
  arising from $\varepsilon_{\mathrm{nat}}$ and without containing $K$ in the span of its image.
  Remark 4 (Sentence 1) also fails at $(2, \mathbb{F}_2)$: taking $\sigma = \mathrm{id}$,
  $M = E_{0,0} + E_{0,1} + E_{1,1} + E_{1,2} + E_{2,0} \in M_3^0(\mathbb{F}_2)$
  (`fanoRemark4Matrix`, nonsingular of rank $3$, so $[M]$ defines a quotient of
  $\varepsilon_{\mathrm{nat}}$ and $\varepsilon_{\mathrm{id}}$), and
  $N = E_{1,2} + E_{2,0} \notin \langle I \rangle$ (`fanoMatrix`), we have $f(N, M) = 0$, yet
  $\mathcal{H}_{N,\mathrm{id}} = \mathcal{H}_{\mathrm{Fano}}$ does not arise from
  $\varepsilon_{\mathrm{id}}/[M]$ or $\varepsilon_{\mathrm{nat}}/[M]$ because both
  $\langle \varepsilon_{\mathrm{id}}(\mathcal{H}_{\mathrm{Fano}}) \rangle$ and $[M]$ lie inside
  the projective hyperplane orthogonal to $(0,1,1)^\top \otimes (0,0,1)$, whose preimage is a
  strictly larger quasi-singular hyperplane. Thus Remark 4 (Sentence 1) also requires
  $n \ge 3 \lor |\mathbb{F}| \ge 3$, whereas its specialization to $\varepsilon_{\mathrm{nat}}/[I]$
  and quasi-singular hyperplanes (`main.tex:657–658`) holds unconditionally because every
  quasi-singular hyperplane is maximal.
- **Formal counterexamples and repairs (`MatrixHyperplanes.lean`, `PointLineEmbeddings.lean`, `QuotientEmbeddings.lean`)**:
  - Proposition 2.3 counterexample:
    `Papers.arxiv_2306_17079.exists_quotient_arisesFrom_not_arisesFrom_naturalEmbedding`.
  - Remark 4 (Sentence 1) counterexamples:
    `Papers.arxiv_2306_17079.exists_quotient_matrixHyperplane_saturationForm_zero_not_arisesFrom`
    and `Papers.arxiv_2306_17079.exists_natural_quotient_saturationForm_zero_not_arisesFrom`.
  - Sharp repairs: `Papers.arxiv_2306_17079.ProjEmbedding.arisesFrom_quotient_iff_of_isMaximalSubspace`
    (assuming maximality of $\mathcal{H}$), `Papers.arxiv_2306_17079.ProjEmbedding.arisesFrom_quotient_iff`
    (exact unconditional equivalence without maximality),
    `Papers.arxiv_2306_17079.arisesFrom_quotient_matrixHyperplane_iff` (Remark 4 under
    `3 ≤ n ∨ ∃ c : F, c ≠ 0 ∧ c ≠ 1`), and
    `Papers.arxiv_2306_17079.arisesFrom_quotient_one_natural_iff_singular`
    (unconditional Remark 4 for $\varepsilon_{\mathrm{nat}}/[I]$ on quasi-singular hyperplanes).

### 5. Section 6, Lemma 6.1 (`main.tex:633–637`) — Characteristic-2 Converse

- **Source statement (`arXiv:2306.17079v2`, `main.tex:633–637`)**: States without restriction on
  $\mathrm{char}(\mathbb{F})$ that $[S]$ defines a quotient of $\varepsilon_{\mathrm{nat}}$ only if
  every matrix in $S \setminus \{O\}$ has rank at least $3$.
- **Discrepancy**: The forward implication holds for all $\sigma$ and all fields
  (`definesQuotient_of_forall_three_le_rank`). The converse for $\varepsilon_{\mathrm{nat}}$ requires
  $\mathrm{char}(\mathbb{F}) \neq 2$: although every rank-$2$ matrix is a sum of two rank-$1$ matrices
  in $M_{n+1}(\mathbb{F})$, in characteristic $2$ a traceless rank-$2$ matrix need not be a sum of two
  *traceless* rank-$1$ matrices. Specifically, for every $n \ge 2$ and field $\mathbb{F}$ with
  $(2 : \mathbb{F}) = 0$, the diagonal matrix $E_{0,0} + E_{1,1}$ (`rankTwoTracelessCounterexample`)
  is traceless of rank $2$, yet spans a projective point defining a quotient of
  `naturalEmbedding n hn F`. Note that Theorem 6.2 does not use this converse and holds in all
  characteristics.
- **Formal counterexample and repair (`QuotientEmbeddings.lean`)**:
  - Counterexamples: `Papers.arxiv_2306_17079.definesQuotient_rankTwoTracelessCounterexample`
    (all $n \ge 2$ and `(2 : F) = 0`) and
    `Papers.arxiv_2306_17079.exists_definesQuotient_rank_two_zmod2`.
  - Sharp repair under `(2 : F) ≠ 0`:
    `Papers.arxiv_2306_17079.forall_three_le_rank_of_definesQuotient_naturalEmbedding` and
    `Papers.arxiv_2306_17079.definesQuotient_naturalEmbedding_iff`.
