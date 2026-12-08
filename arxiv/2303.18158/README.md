# `arxiv-2303.18158`: Constrained Optimization of Rank-One Functions with Indicator Variables

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of all theoretical results in Sections
1–3 and Appendix A of:

> Soroosh Shafiee and Fatma Kılınç-Karzan, *Constrained Optimization of Rank-One Functions with
> Indicator Variables*, `arXiv:2303.18158v2`.

Package modules: [`Papers/arxiv_2303_18158/`](Papers/arxiv_2303_18158/)
(`Papers.arxiv_2303_18158`). All paper declarations live in `namespace Papers.arxiv_2303_18158`.

Section 4 (`sections/numerical.tex`, JuMP/MOSEK 10 numerical experiments on sparse nonnegative
logistic regression) and Appendix B (`sections/appendix.tex`, empirical benchmark plots) are
computational evaluation sections and are not formalized.

## Source & Attribution

- **Title**: *Constrained Optimization of Rank-One Functions with Indicator Variables*
- **Author(s)**: Soroosh Shafiee, Fatma Kılınç-Karzan
- **Copyright**: Copyright © 2023 Soroosh Shafiee, Fatma Kılınç-Karzan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.18158 (`arXiv:2303.18158v2`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Map

### Shared Convex Analysis (`PaperLib/`)
- [`PaperLib/Analysis/Convex/LinearImageClosure.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Convex/LinearImageClosure.lean):
  finite-dimensional relative-interior image/slice-closure theorems and closedness of linear images
  of closed convex sets under trivial recession kernel (Rockafellar Theorems 6.6, 6.5.1, 9.1).

### Paper Modules (`Papers/arxiv_2303_18158/`)
| Module | Scope | Source Correspondence (`arXiv:2303.18158v2`) |
| :--- | :--- | :--- |
| [`PerspectiveCone.lean`](Papers/arxiv_2303_18158/PerspectiveCone.lean) | Origin-pinned perspective $h^+$, closed perspective $h^\pi$, epigraph cones, closure, pointedness, linearity characterization, Ben-Tal–Nemirovski conic representation + positive witness | Section 2.1 (Lemma 1, Lemma 2, Remark 1) |
| [`ConicMixedBinary.lean`](Papers/arxiv_2303_18158/ConicMixedBinary.lean) | Conic mixed-binary sets $\bar{\mathcal{S}}$, convex & closed convex hulls, substructure $\mathcal{W}$, finite-sum linking lemmas + positive witness | Section 2.1–2.2 (definition of $\mathcal{W}$, Lemma 3, definition of $\mathcal{S}(\Delta, \mathbb{K})$, Proposition 1, Theorem 2.1, Proposition 2, Lemma 4(i)) |
| [`ProblemSets.lean`](Papers/arxiv_2303_18158/ProblemSets.lean) | Sign-constrained cone $\mathcal{X}$, separable set $\mathcal{H}$, rank-one set $\mathcal{T}$, co-occurrence graph $G_{\mathcal{Z}}$, affine-slice closure, `EReal` sum elimination | Definitions of $\mathcal{H}$ and $\mathcal{T}$, Lemma 4(ii) |
| [`Separable.lean`](Papers/arxiv_2303_18158/Separable.lean) | Closed convex hull of $\mathcal{H}$, Assumption 2 sharpness, totally unimodular Remark 2 (counterexample + repair + positive witness), $\kappa = 1$ cardinality specialization (counterexample + repair) | Section 3.1 (Theorem 3.1, Remark 2), Section 3.3 ($\kappa = 1$) |
| [`RankOneConnected.lean`](Papers/arxiv_2303_18158/RankOneConnected.lean) | Connected-graph recession lemma, extended set $\overline{\mathcal{T}}$, Proposition 3, Theorem 3.2, connectedness sharpness witness + positive witness | Section 3.2.1 (Lemma 5, definition of $\overline{\mathcal{T}}$, Proposition 3, Theorem 3.2) |
| [`RankOnePartitioned.lean`](Papers/arxiv_2303_18158/RankOnePartitioned.lean) | Partitioned-graph block decomposition, recession lemma, extended set $\widetilde{\mathcal{T}}$, Proposition 4, Theorem 3.3 + positive witness | Section 3.2.2 (block-indexing notation, Lemma 10, definition of $\widetilde{\mathcal{T}}$, Proposition 4, Theorem 3.3) |
| [`RankOneSignConstrainedAux.lean`](Papers/arxiv_2303_18158/RankOneSignConstrainedAux.lean) | Sign-constrained rank-one recession lemma, extended sets $\widehat{\mathcal{T}}, \overline{\mathcal{T}}_s$, Proposition 5, Lemma 12 | Section 3.3 (Lemma 11, definition of $\widehat{\mathcal{T}}$, Proposition 5, Lemma 12) |
| [`RankOneSignConstrained.lean`](Papers/arxiv_2303_18158/RankOneSignConstrained.lean) | Closed convex hull of $\widehat{\mathcal{T}}$, three-regime sequence approximation, Theorem 3.4, non-vacuity witness | Section 3.3 (Theorem 3.4, remark comparing with Han–Gómez) |
| [`BinaryPolyhedra.lean`](Papers/arxiv_2303_18158/BinaryPolyhedra.lean) | Hoffman–Kruskal binary hull lemma, $\Delta_1(\mathcal{Z})$, diagonal TU example, cardinality / weak hierarchy / general $\mathcal{Z}\setminus\{0\}$ / strong hierarchy hulls, Lemma 8 errata | Section 3.2.1 & Appendix A (Example 1, Lemma 6, Lemma 7, Lemma 8, Lemma 9) |
| [`PartitionedBinaryPolyhedra.lean`](Papers/arxiv_2303_18158/PartitionedBinaryPolyhedra.lean) | Partitioned binary set $\Delta_p(\mathcal{Z})$, fiber slices $\mathcal{Z}_i$, Lemma A.1 erratum counterexample, lifted and Fourier–Motzkin characterizations + positive witness | Section 3.2.2 & Appendix A (Lemma A.1) |
| [`SignConstrainedBinaryPolyhedra.lean`](Papers/arxiv_2303_18158/SignConstrainedBinaryPolyhedra.lean) | Sign-constrained binary set $\Omega(\mathcal{Z})$, cardinality & weak hierarchy ideal hulls, Lemma A.2(i) erratum + repair, Lemma A.2(ii) lifted characterization | Section 3.3 & Appendix A (Lemma 13, Lemma A.2, Lemma 14) |
| [`StrongHierarchyOmegaPolyhedra.lean`](Papers/arxiv_2303_18158/StrongHierarchyOmegaPolyhedra.lean) | Strong hierarchy extended $\Omega$ hull, $d = 1$ boundary erratum counterexample + repair | Section 3.3 & Appendix A (Lemma 15) |

## Formalization Notes

This section documents six statement-level errata in `arXiv:2303.18158v2` (each backed by a
compiling Lean counterexample under all standing and local hypotheses plus a sharp repaired
theorem) and four proof-level gaps repaired cleanly without weakening theorem statements, for:

> Soroosh Shafiee and Fatma Kılınç-Karzan, *Constrained Optimization of Rank-One Functions with
> Indicator Variables*, `arXiv:2303.18158v2`.

---

### Statement-Level Errata (With Compiling Lean Counterexamples and Sharp Repairs)

#### 1. Missing closure operator in Remark 2
- **Source location**: `sections/application.tex`, lines 80–86
  (displayed equation on line 84, `arXiv:2303.18158v2`).
- **Issue & counterexample**: Remark 2 writes $\mathrm{conv}(\mathcal{H}) = \ldots$ instead of
  $\mathrm{cl}\,\mathrm{conv}(\mathcal{H}) = \ldots$. Even for a totally unimodular binary set
  $\mathcal{Z} = \{0, 1\}$ in dimension $d = 1$ (with $F = 0$, $f = 0$), $\mathcal{I} = \emptyset$,
  and $h(x) = |x|$ (proper, lower semicontinuous, convex, $h(0) = 0$), the recession boundary point
  $(1, 1, 0)$ satisfies $h^\pi(1, 0) = 1 \le 1$ and thus lies in the right-hand side, whereas every
  point of $\mathrm{conv}(\mathcal{H})$ with $z = 0$ is a convex combination of points in
  $\mathcal{H}$ with $z = 0$ (hence $x = 0$), so $(1, 1, 0) \notin \mathrm{conv}(\mathcal{H})$.
- **Compiling Lean counterexample**:
  `Papers.arxiv_2303_18158.erratum_remark2_not_closed` in
  `Papers/arxiv_2303_18158/Separable.lean`.
- **Sharp repaired theorem**:
  `Papers.arxiv_2303_18158.closure_convexHull_separableSet_of_isTotallyUnimodular` in
  `Papers/arxiv_2303_18158/Separable.lean`.

#### 2. Missing closure operator in the $\kappa = 1$ cardinality specialization
- **Source location**: `sections/application.tex`, lines 422–427
  (displayed equation on line 425, `arXiv:2303.18158v2`).
- **Issue & counterexample**: Applying Remark 2 to the cardinality-one binary set
  $\mathcal{Z} = \{z \in \{0, 1\}^d : \mathbf{1}^\top z \le 1\}$ inherits the missing closure
  operator, writing $\mathrm{conv}(\mathcal{T}) = \ldots$ instead of
  $\mathrm{cl}\,\mathrm{conv}(\mathcal{T}) = \ldots$. On $d = 1$ with $\mathcal{I} = \emptyset$,
  $a = 1$, and $h(x) = |x|$ (nonlinear, proper, lower semicontinuous, convex, $h(0) = 0$), the
  point $(1, 1, 0)$ lies in the closed-perspective right-hand side but not in
  $\mathrm{conv}(\mathcal{T})$.
- **Compiling Lean counterexample**:
  `Papers.arxiv_2303_18158.erratum_cardinality_one_not_closed` in
  `Papers/arxiv_2303_18158/Separable.lean`.
- **Sharp repaired theorem**:
  `Papers.arxiv_2303_18158.closure_convexHull_rankOneSet_cardinality_one` in
  `Papers/arxiv_2303_18158/Separable.lean`.

#### 3. Omitted box bounds $0 \le w \le 1$ and $0 \in \mathcal{Z}$ / nonemptiness hypotheses in Lemma 8
- **Source location**: `sections/application.tex`, lines 308–321
  (equation on line 318), and `sections/appendix.tex`, lines 76–90 (`arXiv:2303.18158v2`).
- **Issue & counterexample**:
  1. Fourier–Motzkin elimination of $\lambda \in [0, 1]$ from $0 \le w \le \lambda \le 1$,
     $z^\top f^+_k \ge \lambda$, $z^\top f^-_l \le \lambda$ drops the box constraints $0 \le w \le 1$,
     allowing points outside $[0, 1]$: on $d = 2$ ($\mathrm{Fin}\,2$) with
     $\mathcal{Z} = \{0, 1\}^2$ (satisfying Assumption 3), both $(-1, (0, 0))$ and $(2, (1, 1))$
     satisfy every stated inequality yet lie outside $\mathrm{conv}(\Delta_1(\mathcal{Z}))$.
  2. The decomposition $\Delta_1 = (\{0\} \times \{0\}) \cup (\{0, 1\} \times (\mathcal{Z} \setminus \{0\}))$
     on line 80 of `appendix.tex` requires $0 \in \mathcal{Z}$ (and $\mathcal{Z} \setminus \{0\} \neq \emptyset$):
     on $d = 2$ ($\mathrm{Fin}\,2$) with $\mathcal{Z} = \{(1, 1)\} \subseteq \{0, 1\}^2$ (for which
     $G_{\mathcal{Z}}$ is connected and $\mathcal{Z} \neq \{0\}$, satisfying Assumption 3),
     $(0, (0, 0))$ satisfies $0 \le w \le 1$ and all stated projected inequalities yet lies outside
     $\mathrm{conv}(\Delta_1(\mathcal{Z}))$.
- **Compiling Lean counterexamples**:
  `Papers.arxiv_2303_18158.erratum_lemma8_unbounded_w` and
  `Papers.arxiv_2303_18158.erratum_lemma8_zero_notMem` in
  `Papers/arxiv_2303_18158/BinaryPolyhedra.lean`.
- **Sharp repaired theorems**:
  `Papers.arxiv_2303_18158.convexHull_deltaOne_lifted` and
  `Papers.arxiv_2303_18158.convexHull_deltaOne_of_sdiff_zero_repr` in
  `Papers/arxiv_2303_18158/BinaryPolyhedra.lean`.

#### 4. Missing cross-block simplex inequalities and $0 \in \mathcal{Z}$ hypothesis in Lemma A.1
- **Source location**: `sections/appendix.tex`, lines 161–191
  (equation on line 173, `arXiv:2303.18158v2`).
- **Issue & counterexample**: Eliminating the block multipliers $\lambda \in \mathbb{R}^p$ from
  $\sum_{i \in [p]} \lambda_i \le 1$, $0 \le w_i \le \lambda_i$, $z_i^\top f^-_{il} \le \lambda_i$,
  and $z_i^\top f^+_{ik} \ge \lambda_i$ drops the cross-block simplex inequalities
  $\sum_{i \in [p]} c_i \le 1$ where each $c_i \in \{0, w_i\} \cup \{z_i^\top f^-_{il} : l \in \mathcal{L}_i\}$
  (in addition, the decomposition on line 182 requires $0 \in \mathcal{Z}$, alongside Assumption 4's
  block-disjoint supports and nonempty nonzero fiber slices). On two 1-dimensional blocks
  $\kappa = \mathrm{Fin}\,2$, $d(i) = \mathrm{Fin}\,1$, with
  $\mathcal{Z} = \{0, e_{\langle 0, 0 \rangle}, e_{\langle 1, 0 \rangle}\}$ (satisfying Assumption 4
  and $0 \in \mathcal{Z}$), the point $(w, z) = ((0, 0), (1, 1))$ satisfies every inequality stated
  in Lemma A.1 yet violates $z_{\langle 0, 0 \rangle} + z_{\langle 1, 0 \rangle} \le 1$ and lies
  outside $\mathrm{conv}(\Delta_p(\mathcal{Z}))$.
- **Compiling Lean counterexample**:
  `Papers.arxiv_2303_18158.erratum_lemmaA1_missing_simplex_sum` in
  `Papers/arxiv_2303_18158/PartitionedBinaryPolyhedra.lean`.
- **Sharp repaired theorems**:
  `Papers.arxiv_2303_18158.convexHull_deltaPartition_lifted` and
  `Papers.arxiv_2303_18158.convexHull_deltaPartition_of_fiberSlice_repr` in
  `Papers/arxiv_2303_18158/PartitionedBinaryPolyhedra.lean`.

#### 5. Missing $0 \in \mathcal{Z}$ (and $\Omega \setminus \{0\} \neq \emptyset$) hypotheses in Lemma A.2(i)
- **Source location**: `sections/appendix.tex`, lines 213–222 and
  239–245 (`arXiv:2303.18158v2`).
- **Issue & counterexample**: The decomposition $\Omega = \{0\} \cup (\Omega \setminus \{0\})$
  requires $0 \in \Omega$, i.e., $0 \in \mathcal{Z}$ (which is not implied by Assumption 5). On
  $d = 2$ ($\mathrm{Fin}\,2$) with $\mathcal{Z} = \{(1, 1)\} \subseteq \{0, 1\}^2$ (satisfying
  Assumption 5's pairwise co-occurrence), the origin $((0, 0), (0, 0))$ satisfies all stated
  inequalities of Lemma A.2(i) yet lies outside $\mathrm{conv}(\Omega(\mathcal{Z}))$.
- **Compiling Lean counterexample**:
  `Papers.arxiv_2303_18158.erratum_lemmaA2_zero_notMem` in
  `Papers/arxiv_2303_18158/SignConstrainedBinaryPolyhedra.lean`.
- **Sharp repaired theorem**:
  `Papers.arxiv_2303_18158.convexHull_omegaSet_of_sdiff_zero_repr` in
  `Papers/arxiv_2303_18158/SignConstrainedBinaryPolyhedra.lean`.

#### 6. Dimension $d = 1$ boundary omission in Lemma 15
- **Source location**: `sections/application.tex`, lines 694–710
  (equation on line 703, `arXiv:2303.18158v2`).
- **Issue & counterexample**: For $d = 1$ ($m = 0$), the index set $[d - 1]$ is empty, so the
  inequality $\tilde z^0_d \le \tilde z^0_j \le 1 - \mathbf{1}^\top w$ ($\forall j \in [d - 1]$) is
  vacuous and leaves $\tilde z^0_1$ unbounded above. Setting $q = (0, 2)$, $\tilde z^0 = (2)$,
  $\tilde z^1 = (0)$ satisfies every constraint of Lemma 15 yet $(0, 2) \notin \mathrm{conv}(\Omega)$.
- **Compiling Lean counterexample**:
  `Papers.arxiv_2303_18158.erratum_lemma15_dim_one` in
  `Papers/arxiv_2303_18158/StrongHierarchyOmegaPolyhedra.lean`.
- **Sharp repaired theorems**:
  `Papers.arxiv_2303_18158.convexHull_omegaSet_strongHierarchyBinarySet` (adding
  $\tilde z^0_m \le 1 - \sum_k w_k$ for all $d \ge 1$) and
  `Papers.arxiv_2303_18158.convexHull_omegaSet_strongHierarchyBinarySet_of_pos` (exact original
  system for $d \ge 2$) in `Papers/arxiv_2303_18158/StrongHierarchyOmegaPolyhedra.lean`.

---

### Proof-Level Gaps Repaired Without Modifying Theorem Statements

1. **Zero-slice assumption in proofs of Theorems 3.1, 3.2, 3.3, and 3.4 and `rec(∅)` convention in Lemma 4(ii)**
   (`sections/conic_set.tex` l. 281; `sections/application.tex` ll. 73, 270, 633–650;
   `sections/appendix.tex` ll. 40, 143–152, `arXiv:2303.18158v2`): evaluating the recession
   condition of Lemma 4(ii) on the zero-slice
   $\{\eta \in \mathrm{cl}(\mathcal{U}) : A\eta = 0,\, B\eta = b\} = \{0\}$ implicitly assumes
   $0 \in \mathcal{Z}$ (otherwise the zero-slice is empty, where $\mathrm{rec}(\emptyset)$ does not
   reflect the recession cone of $\mathrm{cl}(\widetilde{\mathcal{U}})$ used in `appendix.tex`
   l. 40). Checking $\mathrm{rec}(\mathrm{cl}(\mathcal{U})) \cap \ker(A) = \{0\}$ directly via
   `Convex.closure_linear_image_eq_image_closure` (and `closure_proj_affine_slice_eq` at a basepoint
   in $\mathcal{Z}$) proves Theorems 3.1–3.4 unconditionally as stated, while
   `closure_proj_affine_slice_eq_of_zero_slice` remains sound in Lean because
   `Set.recessionCone ℝ ∅ = ⊤` enforces nonemptiness of the zero-slice in nontrivial spaces.
2. **Sign of $\lambda$ in proof of Lemma 11** (`sections/application.tex` l. 475,
   `arXiv:2303.18158v2`): membership $(0, \lambda \mathbf{x}^{kl}, \mathbf{z}^{kl}) \in \mathcal{T}$
   requires $\lambda \ge 0$ rather than $\lambda \in \mathbb{R}$ when $\mathcal{I} \neq \emptyset$;
   $\lambda \ge 0$ suffices for the $\lambda \to +\infty$ limit (`RankOneSignConstrainedAux.lean`).
3. **Exact sum equality in proof of Proposition 5** (`sections/application.tex` ll. 513, 525,
   `arXiv:2303.18158v2`): taking $t = \mathbf{0}$ (when $a^\top x = 0$) or
   $\hat t^k = h(a^\top \hat x^k) e_k$ yields $\mathbf{1}^\top t \le \tau$ rather than
   $\mathbf{1}^\top t = \tau$; taking $t = \tau e_{i_0}$ and $\hat t^k = \tau e_k$ achieves exact
   equality while preserving $h(a_i s_i) \le t_i$ via $h(0) = 0$ (`RankOneSignConstrainedAux.lean`).
4. **Relative-interior qualification failure in proof of Theorem 3.4**
   (`sections/application.tex` l. 631, `arXiv:2303.18158v2`): when $\mathcal{I} = [d]$ and all
   entries of $a$ have the same sign, every point of $\mathrm{conv}(\widehat{\mathcal{T}})$
   satisfies $0 \le s_i \le x_i$, so the slice $a^\top x = a^\top s$ forces $x = s$ and misses
   $\mathrm{rint}(\mathrm{conv}(\widehat{\mathcal{T}}))$, invalidating the relative-interior
   hypothesis of Lemma 4(ii). Theorem 3.4 holds unconditionally: our proof in
   `RankOneSignConstrained.lean` establishes closedness directly via `Convex.isClosed_linear_image`
   and proves the reverse inclusion via an explicit three-regime sequence approximation
   ($\mathcal{I} \neq \mathrm{univ}$, mixed signs in $a$, and uniform sign in $a$ with
   $\mathcal{I} = \mathrm{univ}$).
