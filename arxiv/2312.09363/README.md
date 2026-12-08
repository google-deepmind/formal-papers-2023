# A Continuous Field of Roe Algebras (`arXiv:2312.09363`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of V. Manuilov, *A continuous field of Roe algebras*, `arXiv:2312.09363v3`
(`v2`, `2025-03-05` revision; compiled LaTeX source `main.tex`, lines
1–718 through `\end{document}`), verified under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`) with zero external axioms and zero unproved conjectures.

All paper-specific declarations live inside `namespace Papers.arxiv_2312_09363` and are exported
through [`Papers/arxiv_2312_09363/`](Papers/arxiv_2312_09363/). Reusable background theory on
Fell's continuous fields of $C^*$-algebras and uniform Roe $C^*$-algebras is formalized in:

- [`PaperLib/Analysis/CStarAlgebra/ContinuousField.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CStarAlgebra/ContinuousField.lean)
  (`CStarAlgebra.IsContinuousField`, `CStarAlgebra.asymptoticFieldSubalgebra`,
  `CStarAlgebra.isContinuousField_asymptotic`)
- [`PaperLib/Analysis/CStarAlgebra/UniformRoe.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/CStarAlgebra/UniformRoe.lean)
  (`Metric.uniformRoeSubalgebra`, `Metric.UniformRoeAlgebra`, `Metric.HasBoundedGeometryDiscrete`,
  `Metric.exists_posSqrt_and_inv_mem_uniformRoeSubalgebra`)

## Formalization Context

Every compiled definition, lemma, proposition, corollary, and theorem of Sections 1–7 is formalized
faithfully. Six literal statements in `main.tex` fail as written on genuine intended-domain spaces;
for each one we provide an explicit compiling Lean counterexample satisfying all standing paper
hypotheses (see `## Formalization Notes` for full mathematical details) together with the repaired
general theorem and, where applicable, the exact verbatim compact-space specialization:

1. **Control-function positivity (Section 1, Definition 1.1, Theorem 1.2, and Lemma 1.3)**:
   `IsControlFun` adds $F(t) > 0$ for $t > 0$;
   `not_isCompact_controlledDeloneClosure_zeroHalfControlFun` and
   `exists_not_tendsto_deloneCovRad_zero_zeroHalfControlFun` refute compactness and $R(D_n) \to 0$
   when $F$ vanishes on $[0, 1/2]$.
2. **Fixed-trivialization cell-matrix criterion (Section 2, line 272)**: sufficiency holds for
   finite-propagation operators (`isUniformlyLocallyCompactL2_of_tendsto_trivializedCellProj`),
   while `exists_spakulaRoe_not_uniform_trivializedCellProj_real` refutes necessity on
   $(\mathbb{R}, \mathrm{volume})$ for every choice of cell trivializations.
3. **Null boundaries and $L^2$-direct sum (Section 5, Lemma 5.1 and line 472)**:
   `exists_isManuilovPartition_pos_boundary_measure_real` shows `(V0)–(V4)` alone admit
   positive-measure shared boundaries; weighted Voronoi partitions (`exists_isNullBoundaryPartition`)
   restore null boundaries and `L²(X) ≃ ⊕_{u ∈ D} L²(V_u)`.
4. **Uniform small-ball measure decay for $m^n \to \infty$ (Section 6, Lemma 6.1)**:
   `exists_controlledDelone_seq_cellDim_le_one` constructs a shrinking-segments counterexample with
   $m^n \le 1$; adding `HasUniformSmallBallDecay μ` (automatic on compact spaces) restores
   $m^n \to \infty$ (`tendsto_cellSubspaceMinDim_atTop`,
   `tendsto_cellSubspaceMinDim_atTop_of_compactSpace`).
5. **Asymptotic compression and range density on non-compact spaces (Section 6, Corollary 6.2 and Lemma 6.3)**:
   `exists_spakulaRoe_not_approx_canonicalAlphaBeta_real` refutes both claims on $C^*_k(\mathbb{R})$.
   Both hold unconditionally on the discretization Roe $C^*$-algebra
   $C^*_{\mathcal{D}}(X) \subseteq C^*_k(X)$ (`tendsto_alphaRaw_betaRaw_sub_zero`,
   `closure_iUnion_range_alphaRaw_eq_discretizationRoeSubalgebra`) and hold verbatim on $C^*_k(X)$
   for compact spaces (`discretizationRoeSubalgebra_eq_spakulaRoeSubalgebra_of_compactSpace`).
6. **Asymptotic multiplicativity and continuous field at $\infty$ (Section 7, Lemma 7.1, Corollary 7.2, and Theorem 7.6)**:
   `exists_spakulaRoe_not_asymp_mult_and_sectionSpace_not_mul_closed_real` refutes asymptotic
   multiplicativity of $\beta^{D_n}$ and multiplicative closure of $A = J + B$ for
   $A_\infty = C^*_k(\mathbb{R})$. Replacing the fiber at $\infty$ by $C^*_{\mathcal{D}}(X)$
   establishes the continuous field over `OnePoint ℕ` and $T = \{D_n\} \cup \{X\} \subseteq
   \overline{\mathcal{D}}_F$ for arbitrary proper bounded-geometry spaces without isolated points,
   and recovers the verbatim fiber $A_\infty = C^*_k(X)$ on compact spaces, witnessed concretely on
   $(\mathbb{R}, \mathrm{volume})$ (`isContinuousField_roeAlgebras_real_witness`) and on
   $([0, 1], \mathrm{Measure.comap}\;\mathrm{Subtype.val}\;\mathrm{volume})$
   (`isContinuousField_spakulaRoeAlgebras_unitIcc_witness`).

## Module Map

| Section | Source (`main.tex`) | Lean Module | Key Declarations (`Papers.arxiv_2312_09363`) |
|:--- |:--- |:--- |:--- |
| §1 | Section 1, Definition 1.1, Theorem 1.2, Lemma 1.3 | `ControlledDelone.lean` | `IsDeloneWith`, `exists_isDeloneWith`, `IsControlFun`, `ChabautyMetricCloseds`, `isCompact_controlledDeloneClosure`, `tendsto_deloneCovRad_zero_of_tendsto_univ`, Note 1 counterexamples |
| §2 | Section 2, eqs. (2.1)–(2.2), Špakula $C^*_k(X)$, l.272 | `RoeAlgebras.lean`, `RoeAlgebrasErratum.lean` | `mulC0Hom`, `dense_span_mulC0Hom_range`, `eq_zero_of_isCompactOperator_mulC0Hom`, `RoeL2Algebra`, `SpakulaRoeAlgebra`, `spakulaRoeSubalgebra_eq_roeL2Subalgebra`, `isUniformlyLocallyCompactL2_of_tendsto_trivializedCellProj`, Note 2 counterexample |
| §3 | Section 3, Definition 3.1, Lemma 3.2, Lemma 3.3, Lemma 3.4 | `PartitionOfUnity.lean` | `HasBoundedGeometryMeasure`, `hasBoundedGeometryDiscrete_of_isRDiscrete`, `IsDelonePartitionOfUnity`, `exists_isDelonePartitionOfUnity`, `gramOperator`, `gramOperator_isPositive_and_isUnit`, `gramOperatorSqrt`, `gramOperatorInvSqrt` |
| §4 | Section 4, Lemma 4.1, Lemma 4.2, homotopy remark (l.418) | `DiscretizationIsometry.lean`, `DiscretizationMaps.lean` | `discretizationIsometry`, `discretizationProj`, `tendsto_discretizationProj_strong`, `alphaHom`, `betaCLM`, `betaCLM_completelyPositive`, `continuous_alphaHom_convexCombPou`, `continuous_betaCLM_convexCombPou`, `exists_unitary_intertwining_discretizationIsometry` |
| §5 | Section 5, Lemma 5.1, l.472, Lemma 5.2 | `CellPartition.lean`, `CellBoundaryErratum.lean`, `CellSubspaces.lean` | `IsManuilovPartition`, `exists_isManuilovPartition`, `IsNullBoundaryPartition`, `exists_isNullBoundaryPartition`, `CellL2.hilbertSumEquiv`, Note 3 counterexample, `cellSubspaceProj`, `tendsto_cellSubspaceProj_strong` |
| §6 | Section 6, Lemma 6.1, Corollary 6.2, Lemma 6.3 | `CellSubspaces.lean`, `CellDimErratum.lean`, `RangeDensity.lean`, `RoeFieldErratum.lean` | `HasUniformSmallBallDecay`, `tendsto_cellSubspaceMinDim_atTop`, `tendsto_cellSubspaceMinDim_atTop_of_compactSpace`, Note 4 counterexample, `DiscretizationRoeAlgebra`, `tendsto_alphaRaw_betaRaw_sub_zero`, `closure_iUnion_range_alphaRaw_eq_discretizationRoeSubalgebra`, compact verbatim specializations, Note 5 counterexamples |
| §7 | Section 7, Lemma 7.1, Corollary 7.2, Lemma 7.3, Corollary 7.4 (eq. (7.1)), Lemma 7.5, Theorem 7.6 | `RoeFieldErratum.lean`, `ContinuousFieldRoe.lean` | Note 6 counterexamples, `tendsto_norm_betaRaw`, `tendsto_norm_betaCLM`, `onePointNatHomeomorphChabautySeq`, `roeFieldSubalgebra`, `isClosed_roeFieldSubalgebra`, `sub_asymptoticSection_mul_mem_zeroIdeal`, `tendsto_norm_roeFieldEval`, `isContinuousField_roeAlgebras_onePoint`, `isContinuousField_canonicalRoeAlgebras_chabautySubspace`, compact verbatim `isContinuousField_canonicalSpakulaRoeAlgebras_*_of_compactSpace`, witnesses on `ℝ` and `[0, 1]` |

## Formalization Notes

The notes below record six mathematical discrepancies found while formalizing V. Manuilov, *A continuous
field of Roe algebras*, `arXiv:2312.09363` (`v2`, `2025-03-05` revision, compiled LaTeX source
`main.tex`, lines 1–718 through `\end{document}`), together with
machine-checked Lean 4 counterexamples (on genuine intended-domain spaces satisfying all standing
hypotheses of the paper) and the amended statements proved under standard Lean axioms. Uncompiled
draft text appearing after `\end{document}` in `main.tex` is outside the scope of the paper and is
not discussed here.

---

### 1. Strict Positivity of Control Functions (Section 1, Definition 1.1, Theorem 1.2, and Lemma 1.3)

- **Source location (`arXiv:2312.09363`, `2025-03-05` revision)**: `main.tex`, Definition 1.1
  (lines 146–149), Theorem 1.2 (lines 162–209, notably line 174), and Lemma 1.3 (lines 212–226,
  notably line 225).
- **Note**: Definition 1.1 defines a control function as a monotone
  continuous map $F : [0, 1] \to [0, 1]$ with $F(0) = 0$, without requiring $F(t) > 0$ for $t > 0$.
  However, the proof of Theorem 1.2 (line 174) explicitly invokes $F(\alpha) > 0$ for $\alpha > 0$,
  and Lemma 1.3 (line 225) deduces $\lim_{n \to \infty} R(D_n) = 0$ from
  $\lim_{n \to \infty} r(D_n) = 0$ and $r(D_n) \ge F(R(D_n))$. If $F$ vanishes on a nondegenerate
  interval $[0, c]$ (even while remaining nontrivial and realizable in the sense of line 151), both
  the compactness of $\overline{\mathcal{D}}_F$ (Theorem 1.2) and Lemma 1.3 fail on the proper
  metric space $\mathbb{R}$ without isolated points.
- **Counterexample (`Papers.arxiv_2312_09363.ControlledDelone`)**:
  - `isLiteralControlFun_zeroHalfControlFun` and `realizable_zeroHalfControlFun`: the continuous
    monotone function $F(t) = \max(0, t - 1/2)$ satisfies Definition 1.1 and the
    realizability condition of line 151.
  - `not_isCompact_controlledDeloneClosure_zeroHalfControlFun`: on $\mathbb{R}$ with basepoint $0$,
    $\overline{\mathcal{D}}_F$ is not compact (an explicit sequence of $F$-controlled Delone sets
    converges in the Chabauty metric to a closed subset with an accumulation point that is neither
    Delone nor equal to $\mathbb{R}$).
  - `exists_not_tendsto_deloneCovRad_zero_zeroHalfControlFun`: there exists a sequence
    $D_n \in \mathcal{D}_F$ converging to $\mathbb{R}$ in the Chabauty metric whose covering radii
    do not converge to $0$ (indeed $R(D_n) = 1/2$ for all $n$, while $r(D_n) \to 0$).
- **Formalization**: Add the positivity condition $F(t) > 0$ for all $t \in (0, 1]$ (`IsControlFun`),
  under which both Theorem 1.2 (`isCompact_controlledDeloneClosure`) and Lemma 1.3
  (`tendsto_deloneCovRad_zero_of_tendsto_univ`) hold verbatim.

---

### 2. Fixed-Trivialization Cell-Matrix Criterion for Uniform Local Compactness (Section 2, line 272)

- **Source location (`arXiv:2312.09363`, `2025-03-05` revision)**: `main.tex`, Section 2, line 272.
- **Note**: Given a Delone partition $\{V_u\}_{u \in D}$ and fixed isometric isomorphisms
  $\zeta_u : \ell^2(\mathbb{N}) \to L^2(V_u)$ with finite-rank projections
  $P_{u, n} = \tilde\zeta_u(p_n)$, line 272 characterizes uniformly locally compact operators
  $T = (T_{uv}) \in C^*(X)$ by the uniform finite-rank truncation condition
  $\forall \varepsilon > 0,\; \exists n \in \mathbb{N},\; \forall u, v \in D,\;
  \|T_{uv} - P_{u, n} T_{uv} P_{v, n}\| < \varepsilon$.
  While sufficiency holds for finite-propagation operators on null-boundary Delone partitions
  (`isUniformlyLocallyCompactL2_of_tendsto_trivializedCellProj`), necessity fails on non-compact
  spaces because Špakula's uniform approximability allows the rank-$\le N$ approximants on
  different cells $V_u$ to span different subspaces rather than lying inside a single uniform
  initial segment $\zeta_u(\mathrm{span}\{\delta_0, \dots, \delta_{n-1}\})$.
- **Counterexample (`Papers.arxiv_2312_09363.RoeAlgebrasErratum`)**:
  - `exists_spakulaRoe_not_uniform_trivializedCellProj_real`: on $(\mathbb{R}, \mathrm{volume})$
    with $D = \mathbb{Z}$ and the unit-interval partition $V_k = (k - 1/2, k + 1/2)$ (which
    satisfies all of (v1)–(v4)), for **every** choice of isometric trivializations
    $\zeta_k : \ell^2(\mathbb{N}) \simeq_{\mathrm{li}} L^2(V_k)$, the block-diagonal rank-one
    orthogonal projection $T = \bigoplus_{k \in \mathbb{Z}} \langle \zeta_k(\delta_{|k|}), \cdot
    \rangle \zeta_k(\delta_{|k|})$ has propagation $\le 1$, is uniformly locally compact (every
    block has rank $1$), belongs to $C^*_k(\mathbb{R})$, and yet satisfies
    $\|T_{kk} - P_{k, n} T_{kk} P_{k, n}\| = 1$ at $k = n$ for every $n \in \mathbb{N}$.
- **Formalization**: Define $C^*_k(X)$ (`spakulaRoeSubalgebra` / `SpakulaRoeAlgebra`) directly from
  Špakula's uniform-approximability condition (`IsUniformlyLocallyCompactL2`, lines 250–255), and
  retain line 272 as a verified sufficient condition
  (`isUniformlyLocallyCompactL2_of_tendsto_trivializedCellProj`,
  `mem_spakulaRoeSubalgebra_of_tendsto_trivializedCellProj`).

---

### 3. Null Boundaries and $L^2$-Direct-Sum Decomposition from `(V1)–(V4)` (Section 5, Lemma 5.1 and line 472)

- **Source location (`arXiv:2312.09363`, `2025-03-05` revision)**: `main.tex`, Section 5, Lemma 5.1
  (lines 425–470) and remark on line 472.
- **Note**: Line 472 asserts that conditions `(V1)–(V3)` imply
  $\mu(\overline{V}_u \cap \overline{V}_v) = 0$ for all $u \neq v \in D$ and
  $L^2(X) = \bigoplus_{u \in D} L^2(V_u)$. However, condition `(V3)` only controls the inner
  collar $\mu(V_u \setminus V_u^{(-\delta)}) \to 0$ (which automatically holds for every open set
  of finite measure by continuity of measure from below, since $V_u = \bigcup_n V_u^{(-1/n)}$),
  and places no upper bound on the boundary measure $\mu(\overline{V}_u \setminus V_u)$.
- **Counterexample (`Papers.arxiv_2312_09363.CellBoundaryErratum`)**:
  - `exists_isManuilovPartition_pos_boundary_measure_real`: on $(\mathbb{R}, \mathrm{volume})$ with
    $D = 2\mathbb{Z} \setminus \{0\}$, grafting complementary fat-Cantor-complement open subsets
    $A, B \subset (-1/3, 1/3)$ of total measure $\le 1/5$ onto the cells of $-2$ and $+2$ yields an
    open family $V$ satisfying all of `(V0)–(V4)` (`IsManuilovPartition`), while
    $\mathrm{volume}(\overline{V}_{-2} \cap \overline{V}_2) \ge 7/15 > 0$ and the nonzero indicator
    $1_K \in L^2(\mathbb{R})$ of $K = (-1/3, 1/3) \setminus (A \cup B)$ is orthogonal to every
    $L^2(V_u)$.
- **Repair (`Papers.arxiv_2312_09363.CellPartition`)**: Replace the Zorn maximal family by a
  weighted Voronoi partition with slightly perturbed positive weights chosen from a residual set
  where all pairwise bisectors have $\mu$-measure zero (`exists_isNullBoundaryPartition`,
  `exists_isNullBoundaryPartition_of_uniform_ball_measure`). The resulting partition
  (`IsNullBoundaryPartition`) satisfies `(V1)–(V4)` together with
  $\mu(X \setminus \bigcup_{u \in D} V_u) = 0$, $\mu(\overline{V}_u \cap \overline{V}_v) = 0$ for
  $u \neq v$, and the unitary Hilbert direct sum $L^2(X, \mu) \simeq_{\mathrm{li}} \bigoplus_{u \in D}
  L^2(V_u, \mu)$ (`CellL2.hilbertSumEquiv`).

---

### 4. Uniform Small-Ball Measure Decay and $m^n \to \infty$ (Section 6, Lemma 6.1)

- **Source location (`arXiv:2312.09363`, `2025-03-05` revision)**: `main.tex`, Section 6, Lemma 6.1
  (lines 510–523, specifically the uniform decay step on line 518).
- **Note**: Line 518 deduces $\lim_{n \to \infty} \sup_{v \in D_n} \mu(B_{2 R(D_n)}(v)) = 0$
  from $\lim_{n \to \infty} R(D_n) = 0$ and bounded geometry, and uses it to conclude
  $\lim_{n \to \infty} m^n = \infty$, where $m^n = \inf_{u \in D_1} \dim H_u^n$. Bounded geometry
  requires $c_R \le \mu(B_R(x)) \le C_R$ for each fixed $R > 0$, which does not force
  $C_R \to 0$ as $R \to 0$ on non-compact spaces, even when $\mu$ is atomless.
- **Counterexample (`Papers.arxiv_2312_09363.CellDimErratum`)**:
  - On `ShrinkSegmentsX` $= \bigcup_{k \in \mathbb{N}} [2k, 2k + 2^{-(k+2)}] \subset \mathbb{R}$
    equipped with the atomless Borel measure `shrinkSegmentsMeasure` assigning rescaled Lebesgue
    mass $1$ to each segment $I_k$, all standing hypotheses hold (`ProperSpace`, `PerfectSpace`,
    `NullSingletonClass`, `HasBoundedGeometryMeasure`, a controlled Delone sequence
    `shrinkDeloneSeq` converging to `ShrinkSegmentsX`, and a clopen null-boundary Manuilov
    partition `shrinkCellPartition` on $D_0$).
  - `exists_pos_forall_pos_exists_le_shrinkSegmentsMeasure_ball` and
    `exists_mem_shrinkDeloneSeq_measure_ball_ge_one`: for every $\delta > 0$,
    $\sup_{v \in D_n} \mu(B_\delta(v)) \ge 1$.
  - `exists_cellDim_le_one_shrinkDeloneSeq` and `exists_controlledDelone_seq_cellDim_le_one`: for
    every $n \in \mathbb{N}$ and every Delone partition of unity on $D_n$, every sufficiently far
    segment $I_k$ contains only one point of $D_n$, so $m^n \le 1$ for all $n$.
- **Repair (`Papers.arxiv_2312_09363.CellSubspaces`)**: Add the uniform small-ball measure decay
  hypothesis `HasUniformSmallBallDecay μ` ($\forall \varepsilon > 0,\; \exists \delta > 0,\;
  \forall x \in X,\; \mu(B_\delta(x)) < \varepsilon$), which holds for Euclidean Lebesgue measure
  (`hasUniformSmallBallDecay_real_volume`) and holds automatically for any atomless Borel measure
  on a compact metric space. Under `HasUniformSmallBallDecay μ` (or `[CompactSpace X]` +
  `[NullSingletonClass μ]`), Lemma 6.1 holds unconditionally
  (`tendsto_cellSubspaceMinDim_atTop`, `tendsto_cellSubspaceMinDim_atTop_of_compactSpace`).

---

### 5. Asymptotic Compression and Range Density in $C^*_k(X)$ on Non-Compact Spaces (Section 6, Corollary 6.2 and Lemma 6.3)

- **Source location (`arXiv:2312.09363`, `2025-03-05` revision)**: `main.tex`, Section 6, Corollary
  6.2 (lines 525–538) and Lemma 6.3 (lines 540–551).
- **Note**: Corollary 6.2 claims
  $\lim_{n \to \infty} (\alpha^{D_n}\beta^{D_n}(T) - T) = 0$ for every $T \in C^*_k(X)$, and
  Lemma 6.3 claims $\bigcup_{n \in \mathbb{N}} \alpha^{D_n}(C^*_u(D_n))$ is norm-dense in
  $C^*_k(X)$. Their proofs invoke the fixed-trivialization truncation of line 272 (Note 2) while
  choosing $n$-dependent trivializations on line 532, write $Q^n \alpha^{D_n}(T) Q^n$ for
  $\alpha^{D_n}\beta^{D_n}(T) = P_{D_n} T P_{D_n}$, and use an inequality $T \ge P T P$ that does
  not hold for non-commuting projections. Both conclusions themselves fail on non-compact spaces
  even under all standing hypotheses plus uniform small-ball decay.
- **Counterexample (`Papers.arxiv_2312_09363.RoeFieldErratum`)**:
  - `exists_spakulaRoe_not_approx_alphaBeta_parametric_real`,
    `exists_spakulaRoe_not_approx_alphaBeta_and_not_in_closure_range_real`, and
    `exists_spakulaRoe_not_approx_canonicalAlphaBeta_real`: on $(\mathbb{R}, \mathrm{volume})$ with
    $D_n = (n + 2)^{-1}\mathbb{Z}$ controlled by $F(t) = t/2$, choosing on each cell
    $V_k = (k - 1/2, k + 1/2)$ ($k \in \mathbb{N}$) a unit vector $e_k \in L^2(V_k)$ orthogonal to
    the finite-dimensional span of all bump functions $\phi_v^{D_n}|_{V_k}$ for $n \le k$ produces
    a block-diagonal rank-one projection $T \in C^*_k(\mathbb{R})$ of propagation $\le 1$ such that
    $1 \le \|\alpha^{D_n}(A) - T\|$ for every $n \in \mathbb{N}$ and every
    $A \in \mathbb{B}(\ell^2(D_n))$. In particular, $1 \le \|\alpha^{D_n}\beta^{D_n}(T) - T\|$ for
    all $n$, and $T \notin \overline{\bigcup_n \alpha^{D_n}(C^*_u(D_n))}$.
- **Repair (`Papers.arxiv_2312_09363.RangeDensity`)**:
  - Define the norm-closed discretization Roe $C^*$-algebra
    $C^*_{\mathcal{D}}(X) := \{T \in C^*(X) \mid \lim_{n \to \infty} \|P_{D_n} T P_{D_n} - T\| = 0\}$
    (`discretizationRoeSubalgebra` / `DiscretizationRoeAlgebra`, and canonical variant
    `canonicalDiscretizationRoeSubalgebra`), satisfying
    $\mathbb{K}(L^2(X, \mu)) \subseteq C^*_{\mathcal{D}}(X) \subseteq C^*_k(X) \subseteq C^*(X)$.
  - On arbitrary proper bounded-geometry spaces, both asymptotic compression
    (`tendsto_alphaRaw_betaRaw_sub_zero`, `tendsto_canonicalAlphaHom_betaCLM_sub_zero`) and range
    density (`closure_iUnion_range_alphaRaw_eq_discretizationRoeSubalgebra`,
    `closure_iUnion_range_canonicalAlphaRaw_eq_canonicalDiscretizationRoeSubalgebra`) hold
    unconditionally for $C^*_{\mathcal{D}}(X)$.
  - Over any compact metric space, $C^*_{\mathcal{D}}(X) = C^*_k(X) = C^*(X) = \mathbb{K}(L^2(X, \mu))$
    (`discretizationRoeSubalgebra_eq_spakulaRoeSubalgebra_of_compactSpace`), recovering both
    Section 6 statements verbatim on $C^*_k(X)$ (`tendsto_alphaRaw_betaRaw_sub_zero_of_compactSpace`,
    `closure_iUnion_range_alphaRaw_eq_spakulaRoeSubalgebra_of_compactSpace`).

---

### 6. Asymptotic Multiplicativity and Continuous-Field Fiber at $\infty$ on Non-Compact Spaces (Section 7, Lemma 7.1, Corollary 7.2, and Theorem 7.6)

- **Source location (`arXiv:2312.09363`, `2025-03-05` revision)**: `main.tex`, Section 7, Lemma 7.1
  (lines 584–591), Corollary 7.2 (lines 593–596), and Theorem 7.6 (lines 633–639); also proof
  remark in Lemma 7.3 on line 604.
- **Note**: Because Lemma 7.1 relies directly on Corollary 6.2 (Note 5), both asymptotic
  multiplicativity of $\beta^{D_n}$ on Špakula's full algebra $C^*_k(X)$ and multiplicative closure
  of the section space $A = J + B \subset \prod_{t \in T} A_t$ fail on non-compact spaces when
  $A_\infty = C^*_k(X)$.
  (Separately, the proof of $\lim_{n \to \infty} \|\beta^{D_n}(S)\| = \|S\|$ in Lemma 7.3, line 604,
  remarks that $\|P_{D_n} S P_{D_n}\|$ is non-decreasing, which need not hold when the subspaces
  $H^{D_n}$ are not nested; the limit statement itself holds verbatim via strong convergence
  $P_{D_n} \to 1$.)
- **Counterexample (`Papers.arxiv_2312_09363.RoeFieldErratum`)**:
  - `exists_spakulaRoe_not_asymp_mult_parametric_real`,
    `exists_spakulaRoe_not_asymp_mult_scaledIntDelone`, and
    `exists_spakulaRoe_not_asymp_mult_and_sectionSpace_not_mul_closed_real`: on
    $(\mathbb{R}, \mathrm{volume})$ with $D_n = (n + 2)^{-1}\mathbb{Z}$, pairing the high-frequency
    unit vectors $e_k$ of Note 5 with normalized cell-supported vectors
    $f_k \in \mathrm{ran}(P_{D_k}) \cap L^2(V_k)$ produces block-diagonal rank-one operators
    $R, S = R^* \in C^*_k(\mathbb{R})$ of propagation $\le 1$ satisfying
    $1 \le \|\beta^{D_n}(RS) - \beta^{D_n}(R)\beta^{D_n}(S)\|$ for all sufficiently large $n$
    (all $n \in \mathbb{N}$ under `canonicalDelonePou`, and all $n \ge 2$ for arbitrary
    $((n+2)^{-1}, (2(n+2))^{-1})$-Delone partitions of unity). Consequently, $b_R, b_S \in J + B$
    while $b_R b_S \notin J + B$, so $A = J + B$ is not closed under multiplication.
- **Repair (`Papers.arxiv_2312_09363.ContinuousFieldRoe`)**:
  - Replacing the fiber over $\infty$ by $A_\infty = C^*_{\mathcal{D}}(X) \subseteq C^*_k(X)$
    restores Lemma 7.1 (`sub_asymptoticSection_mul_mem_zeroIdeal`), Corollary 7.2 and Lemma 7.5
    (`roeFieldSubalgebra`, `isClosed_roeFieldSubalgebra`), Corollary 7.4
    (`tendsto_norm_roeFieldEval`), and Theorem 7.6 over both `OnePoint ℕ`
    (`isContinuousField_roeAlgebras_onePoint`, `isContinuousField_canonicalRoeAlgebras_onePoint`)
    and the Chabauty subspace $T = \{D_n: n \in \mathbb{N}\} \cup \{X\} \subseteq
    \overline{\mathcal{D}}_F$ (`isContinuousField_canonicalRoeAlgebras_chabautySubspace`) on
    arbitrary proper bounded-geometry spaces without isolated points, witnessed concretely on
    $(\mathbb{R}, \mathrm{volume})$ (`isContinuousField_roeAlgebras_real_witness`).
  - Over any compact metric space without isolated points, $C^*_{\mathcal{D}}(X) = C^*_k(X)$
    recovers the exact verbatim Section 7 statements with fiber $A_\infty = C^*_k(X)$
    (`tendsto_betaSpakulaCLM_mul_of_compactSpace`,
    `isContinuousField_spakulaRoeAlgebras_onePoint_of_compactSpace`,
    `isContinuousField_canonicalSpakulaRoeAlgebras_onePoint_of_compactSpace`,
    `isContinuousField_canonicalSpakulaRoeAlgebras_chabautySubspace_of_compactSpace`), witnessed
    concretely on $([0, 1], \mathrm{Measure.comap}\;\mathrm{Subtype.val}\;\mathrm{volume})$
    (`isContinuousField_spakulaRoeAlgebras_unitIcc_witness`).

## Source & Attribution

- **Title**: *A continuous field of Roe algebras*
- **Author**: V. Manuilov
- **Original copyright**: Copyright © 2023–2025 V. Manuilov
- **Source identifier**: `arXiv:2312.09363` (`v2`, `2025-03-05` revision), <https://arxiv.org/abs/2312.09363>
- **Source license**: Creative Commons Attribution 4.0 International (CC BY 4.0),
  <https://creativecommons.org/licenses/by/4.0/> (full legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>). The source material is provided without
  warranties (see Section 5 of the CC BY 4.0 legal code).
- **Modifications / Adaptation notice**: This Lean 4 formalization is an AI-generated adaptation of
  the original LaTeX paper into formal Lean 4 definitions, statements, machine-checked proofs,
  errata counterexamples, and repaired statements. No endorsement by the original author is implied.
