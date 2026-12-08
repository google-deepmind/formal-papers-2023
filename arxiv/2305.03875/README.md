# Kronecker Product of Tensors and Hypergraphs: Structure and Dynamics

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Kronecker Product of Tensors and Hypergraphs: Structure and Dynamics*
(`arXiv:2305.03875v4`), verified under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero external megatheorems and zero conditional conjecture or preprint
hypotheses.

## Formalization Notes

The notes below record mathematical statement discrepancies and precision notes identified while
formalizing Joshua Pickard, Can Chen, Cooper Stansbury, Amit Surana, Anthony M. Bloch, and Indika
Rajapakse, *Kronecker Product of Tensors and Hypergraphs: Structure and Dynamics*,
`arXiv:2305.03875v4` (`main.tex`, DOI:
`https://doi.org/10.1137/23m1592547`). Each item cites the compiled source location, links a
verified Lean 4 counterexample on canonical carriers satisfying the paper's standing assumptions,
and identifies the amended theorem proved under standard Lean axioms.

---

### 1. Hankel and Toeplitz Rows of Property 2.9 (`main.tex:458–465`)

- **Source location**: Section 2.4, Property 2.9 (`main.tex:458–465`).
- **Compiled statement**: Property 2.9 lists `Hankel` and `Toeplitz` (citing Batselier & Wong,
  2017) on both sides of the preservation display, asserting that the tensor Kronecker product
  $\mathsf{B} \otimes \mathsf{C}$ of $k$th-order Hankel (respectively Toeplitz) tensors is again a
  single-level Hankel (respectively Toeplitz) tensor (whereas the `banded` row on lines 461–462
  explicitly maps `banded` to `block banded`).
- **Mathematical analysis**: In Batselier & Wong (2017, Lemma 3.3), the Kronecker product of Hankel
  (respectively Toeplitz) tensors is shown to be a *block-Hankel tensor with Hankel blocks*
  (respectively *block-Toeplitz tensor with Toeplitz blocks*), not a single-level Hankel or
  Toeplitz tensor under row-major flattened indexing `((i - 1) m + j)`. Across block boundaries,
  equal index sums or constant index shifts need not preserve entries.
- **Verified counterexamples (`TensorStructureAndSpectra.lean`)**:
  - `Papers.arxiv_2305_03875.not_hankel_preserved_finTensorKronecker`: for every order $k \ge 2$,
    exhibits supersymmetric nonnegative Hankel tensors $\mathsf{B}, \mathsf{C} \in
    \mathbb{R}^{2 \times \dots \times 2}$ whose Kronecker product $\mathsf{B} \otimes \mathsf{C}
    \in \mathbb{R}^{4 \times \dots \times 4}$ fails `IsHankelTensor`.
  - `Papers.arxiv_2305_03875.not_toeplitz_preserved_finTensorKronecker`: for every order
    $k \ge 2$, exhibits nonnegative Toeplitz tensors $\mathsf{B}, \mathsf{C} \in
    \mathbb{R}^{2 \times \dots \times 2}$ ($\mathsf{B}$ supersymmetric) whose Kronecker product
    fails `IsToeplitzTensor`.
- **Amended theorems (`TensorStructureAndSpectra.lean`)**:
  - `Papers.arxiv_2305_03875.IsHankelTensor.finTensorKronecker`: proves
    `IsBlockHankelWithHankelBlocks (finTensorKronecker B C)`.
  - `Papers.arxiv_2305_03875.IsToeplitzTensor.finTensorKronecker`: proves
    `IsBlockToeplitzWithToeplitzBlocks (finTensorKronecker B C)`.

---

### 2. Transposed Singular-Value Indices in HOSVD Proof Prose (`main.tex:565`)

- **Source location**: Section 2.6, proof of Property 2.17 (`main.tex:559–566`, immediately
  following Equation `(2.16)`).
- **Compiled statement**: Equation `(2.16)` (`main.tex:561–562`) writes out the unpermuted block
  ordering $\|\mathsf{S}_{j_p=1}\|_F \|\mathsf{R}_{j_p=1}\|_F \ge \dots \ge
  \|\mathsf{S}_{j_p=1}\|_F \|\mathsf{R}_{j_p=m_p}\|_F \ge \dots \ge
  \|\mathsf{S}_{j_p=n_p}\|_F \|\mathsf{R}_{j_p=1}\|_F \ge \dots \ge
  \|\mathsf{S}_{j_p=n_p}\|_F \|\mathsf{R}_{j_p=m_p}\|_F$, which requires the inter-block boundary
  inequality $\|\mathsf{S}_{j_p=i}\|_F \|\mathsf{R}_{j_p=m_p}\|_F \ge
  \|\mathsf{S}_{j_p=i+1}\|_F \|\mathsf{R}_{j_p=1}\|_F$. Line 565 transposes $i$ and $i+1$, writing:
  *"When $\|\mathsf{S}_{j_p=i+1}\|_F \|\mathsf{R}_{j_p=m_p}\|_F \ge
  \|\mathsf{S}_{j_p=i}\|_F \|\mathsf{R}_{j_p=1}\|_F$ for all indices $i$, (2.16) is satisfied."*
- **Verified counterexamples (`HOSVD.lean`)**:
  - `Papers.arxiv_2305_03875.not_wellConditioned_swapped_ineq_of_strictAnti` and
    `Papers.arxiv_2305_03875.exists_isHOSVD_finTuckerKronecker_not_swapped_ineq`: whenever
    $\mathsf{S}$ has strictly decreasing $p$-mode singular values and $\mathsf{R}$ is nonzero with
    ordered $p$-mode singular values, the transposed inequality on line 565 does not hold as stated,
    even on well-conditioned HOSVD pairs whose unpermuted Kronecker product satisfies `IsHOSVD`.
- **Amended theorems (`HOSVD.lean`)**:
  - `Papers.arxiv_2305_03875.isModeOrdered_finTensorKronecker_iff` and
    `Papers.arxiv_2305_03875.isHOSVD_finTuckerKronecker_of_wellConditioned`: characterize Equation
    `(2.16)` via `modeSingularValue S p ⟨i + 1, hi⟩ * modeSingularValue R_core p ⟨0, hm p⟩ ≤
    modeSingularValue S p ⟨i, ...⟩ * modeSingularValue R_core p ⟨m p - 1, ...⟩`, alongside the
    unconditional mode-permuted HOSVD theorem `Papers.arxiv_2305_03875.IsHOSVD.hosvdKronecker`.

---

### 3. $(k - 1)!$ Normalization Between Tensor and Combinatorial Kronecker Hypergraphs (`main.tex:690–805`)

- **Source location**: Section 3.1 (`main.tex:604, 609–614`), Section 3.2 (Definition 3.5,
  `main.tex:690–696`; Properties 3.3, 3.5, and 3.7, `main.tex:702–766`), and Section 3.3
  (Properties 3.8 and 3.10, `main.tex:773–776, 800–805`).
- **Compiled statements**: Section 3.1 fixes unweighted $k$-uniform hypergraphs (`main.tex:604`)
  and the Cooper–Dutle adjacency tensor normalization $\mathsf{A}(\mathcal{H})_{j_1\dots j_k} =
  \frac{1}{(k-1)!}$ on hyperedges (`main.tex:609–614`). Definition 3.5 defines the Kronecker
  hypergraph $\mathcal{H} = \mathcal{H}_1 \otimes \mathcal{H}_2$ by $\mathsf{A}(\mathcal{H}) =
  \mathsf{A}(\mathcal{H}_1) \otimes \mathsf{A}(\mathcal{H}_2)$, while Property 3.3 identifies its
  hyperedge set with the bijection-graph product of size $m n k!$ (`main.tex:702–718`), Property
  3.5 asserts degree vector $\mathbf{d}_1 \otimes \mathbf{d}_2$ (`main.tex:733–744`), Property 3.7
  computes the clique-expansion matrix via $\mathsf{A}(\mathcal{H})\mathbf{1}^{k-2}$
  (`main.tex:755–766`; line 760 has a minor exponent typo $k-1$ corrected to $k-2$ on line 762),
  and Properties 3.8 and 3.10 assert unscaled discrete-time trajectory factorization and stability
  inheritance.
- **Mathematical analysis**: Because each pair of $k$-edges aligns in $k!$ bijections, the
  combinatorial Kronecker hypergraph $\mathcal{H}_1 \otimes_{\mathrm{hg}} \mathcal{H}_2$ of
  Property 3.3 has vertex degrees $d_{\mathcal{H}_1 \otimes_{\mathrm{hg}} \mathcal{H}_2}(u, v) =
  (k - 1)! \, d_{\mathcal{H}_1}(u) d_{\mathcal{H}_2}(v)$ and adjacency tensor
  $$\mathsf{A}(\mathcal{H}_1 \otimes_{\mathrm{hg}} \mathcal{H}_2) = (k - 1)! \,
  \bigl(\mathsf{A}(\mathcal{H}_1) \otimes \mathsf{A}(\mathcal{H}_2)\bigr).$$
  For $k \le 2$, $(k - 1)! = 1$ and both definitions coincide identically. For $k \ge 3$ on
  nonempty hypergraphs:
  1. $\mathsf{A}(\mathcal{H}_1) \otimes \mathsf{A}(\mathcal{H}_2)$ has nonzero entries
     $((k-1)!)^{-2} \notin \{0, ((k-1)!)^{-1}\}$, so no unweighted $k$-uniform hypergraph has
     adjacency tensor $\mathsf{A}(\mathcal{H}_1) \otimes \mathsf{A}(\mathcal{H}_2)$.
  2. On $\mathcal{H}_1 \otimes_{\mathrm{hg}} \mathcal{H}_2$, vertex degrees scale by $(k - 1)!$,
     off-diagonal entries of $\mathsf{A}(\mathcal{H})\mathbf{1}^{k-2}$ equal
     $\mathrm{codeg}_{\mathcal{H}}(u, v) / (k - 1)$ (scaling by $(k - 2)!$ across
     $\mathcal{H}_1 \otimes_{\mathrm{hg}} \mathcal{H}_2$) while the diagonal vanishes identically
     (`contractPair_adjTensor_one_diag`, whereas the set-cardinality formula
     $\lvert\{e \in \mathcal{E} : v_i, v_j \in e\}\rvert$ in `main.tex:635` evaluates to
     $d(v_i)$ at $i = j$, `pairCodegree_self`), discrete-time trajectories scale by
     $((k - 1)!)^{\sum_{r=0}^{t-1} (k-1)^r}$, and discrete-time asymptotic convergence to $0$ on
     factor hypergraphs need not be preserved on $\mathcal{H}_1 \otimes_{\mathrm{hg}} \mathcal{H}_2$
     when initial states lie between the scaled and unscaled basins.
- **Verified counterexamples (`KroneckerHypergraphs.lean`, `KroneckerDynamics.lean`)**:
  - `Papers.arxiv_2305_03875.not_exists_hypergraph_adjTensor_eq_kronecker_singleEdgeCube_three`
    and `Papers.arxiv_2305_03875.singleEdgeCube_three_kroneckerProd_degree_counterexample`.
  - `Papers.arxiv_2305_03875.not_hypergraphDiscIter_kroneckerProd_eq_singleEdgeCube_three`.
  - `Papers.arxiv_2305_03875.not_tendsto_zero_hypergraphDiscIter_kroneckerProd_singleEdgeCube_three`:
    for $\mathcal{H}_1 = \mathcal{H}_2 = \mathrm{singleEdgeCube}(3)$ and $x_0 = y_0 = \frac{4}{5}
    \mathbf{1}$, both factor discrete-time trajectories converge to $0$, whereas the combinatorial
    Kronecker hypergraph trajectory diverges in norm to $+\infty$.
- **Amended theorems (`PaperLib/Combinatorics/Hypergraph/KroneckerProduct.lean`,
  `KroneckerHypergraphs.lean`, `KroneckerDynamics.lean`)**:
  - Exact combinatorial hypergraph identities for all $k \ge 1$ (`Hypergraph.IsUniform.adjTensor_kroneckerProd`,
    `degree_kroneckerProd_eq`, `isRegularOfDegree_kroneckerProd`, `primalGraph_kroneckerProd_eq` on
    adjacency relations, `pairCodegree_kroneckerProd_of_ne`, `discDynIter_kroneckerProd_eq`),
    exact unscaled identities for $k \le 2$ (`discDynIter_kroneckerProd_of_le_two`,
    `tendsto_zero_hypergraphDiscIter_kroneckerProd_of_le_two`), and exact unscaled multilinear
    tensor identities on `Hypermatrix.kronecker` (`contract_kronecker_adjTensor_one`,
    `discDynIter_kronecker`, `tendsto_zero_discDynIter_kronecker`).

---

### 4. Orthogonal Decomposability of Unweighted Hypergraphs, Zero Modes, and Discrete-Time Equilibria (`main.tex:659–683, 781–798`)

- **Source location**: Section 3.1.2, Properties 3.1 and 3.2 (`main.tex:659–683`), and Section 3.3,
  Property 3.9 (`main.tex:781–798`).
- **Mathematical analysis and verified counterexamples**:
  1. **Unweighted $k \ge 3$ `odeco` obstruction (`main.tex:604, 660, 673, 782, 801`)**: For any
     unweighted $k$-uniform hypergraph $\mathcal{H}$ with $k \ge 3$, $\mathsf{A}(\mathcal{H})$ is
     orthogonally decomposable (`IsOdeco`) iff $E(\mathcal{H}) = \emptyset$
     (`Papers.arxiv_2305_03875.isOdeco_adjTensor_iff_edgeSet_eq_empty`,
     `Papers.arxiv_2305_03875.not_isOdeco_singleEdgeCube_three` in `OdecoAndContDynamics.lean`).
     Moreover, for unweighted $2$-uniform loopless graphs, $\mathrm{tr}\,\mathsf{A}(\mathcal{H}) =
     0$ precludes $\forall j, \lambda_j < 0$ on nonempty vertex sets
     (`Papers.arxiv_2305_03875.not_isLocallyAsymptoticallyStable_hypergraphContRHS_two_of_isOdeco`).
     To ensure full non-vacuity across all orders $k \ge 2$ (including weighted hypergraphs and the
     order-4 cubic polynomial system of Section 4.3), Properties 3.1, 3.2, 3.9, and 3.10 are
     proved for arbitrary `odecoTensor` / `IsOdeco` hypermatrices alongside non-vacuous $2$-uniform
     hypergraph specializations along converging initial states
     (`Papers.arxiv_2305_03875.not_isLyapunovStable_hypergraphContRHS_kroneckerProd_two`).
  2. **Zero modal projections and odd-order parity in Properties 3.1 and 3.9 (`main.tex:664–666,
     781–798`)**: In Property 3.1, an initial state $x(0) = \sum_{j=1}^n \alpha_j u_j$ with an
     inactive mode $\alpha_j = 0$ has $\lambda_j \alpha_j^{k-2} = 0$ even when $x(t) \to 0$ and
     $0$ is globally asymptotically stable
     (`Papers.arxiv_2305_03875.erratum3b_cont_zero_mode_counterexample`). Similarly, in Property
     3.9, if $x_1(0) = 0$ or $x_2(0) = 0$, then $x_1(0) \otimes x_2(0) = 0$ remains at $0$
     (`Papers.arxiv_2305_03875.erratum3b_kronecker_zero_init_counterexample`). At the
     neighborhood Lyapunov level, `0` is locally asymptotically stable for even order
     $k = 2m + 2$ iff $\forall j, \lambda_j < 0$
     (`Papers.arxiv_2305_03875.isLocallyAsymptoticallyStable_contDynRHS_odecoTensor_even_iff`),
     whereas for odd order $k = 2m + 3$ it is Lyapunov stable iff $\forall j, \lambda_j = 0$ and
     never locally asymptotically stable on nonempty $V$
     (`Papers.arxiv_2305_03875.isLyapunovStable_contDynRHS_odecoTensor_odd_iff`,
     `Papers.arxiv_2305_03875.not_isLocallyAsymptoticallyStable_contDynRHS_odecoTensor_odd`).
     Repaired trajectory and neighborhood theorems:
     `Papers.arxiv_2305_03875.exists_tendsto_zero_odecoTensor_iff`,
     `Papers.arxiv_2305_03875.exists_tendsto_zero_odecoTensor_iff_of_active`,
     `Papers.arxiv_2305_03875.blowUp_kronecker_odecoTensor_of_tendsto_zero` (for $x_0 \ne 0,
     y_0 \ne 0$), and `Papers.arxiv_2305_03875.not_isLyapunovStable_kronecker_odecoTensor_even`.
  3. **Nonzero discrete-time fixed points and modal thresholds in Property 3.2 (`main.tex:677–685`)**:
     Over $\mathbb{R}$ with possibly negative eigenvalues $\lambda_j < 0$, the fractional-power
     threshold in Property 3.2 is $|\alpha_j| |\lambda_j|^{1/(k-2)}$ (equivalently
     $|\lambda_j \alpha_j^{k-2}|$ for $k \ge 3$), while for $k = 2$ (`main.tex:685`) the
     $1/(k-2)$ exponent is replaced by the active-mode spectral condition
     $\alpha_j = 0 \lor |\lambda_j| \le 1$ (respectively $< 1$, $> 1$). Moreover, for $k \ge 3$
     the origin is unconditionally locally super-attracting
     (`Papers.arxiv_2305_03875.exists_ball_tendsto_zero_discDynIter_odecoTensor`), whereas
     Property 3.2(1)–(3) characterize exact trajectory boundedness, convergence, and divergence.
     Finally, Property 3.2 ends with *"Moreover, all other equilibrium point will inherit the
     behaviour of $x_e$."* While continuous-time equilibria ($\mathsf{T} x_e^{k-1} = 0$) satisfy
     exact translation invariance $\mathsf{T}(x - x_e)^{k-1} = \mathsf{T} x^{k-1}$
     (`Papers.arxiv_2305_03875.equilibrium_inheritance_odecoTensor`), discrete-time fixed points
     satisfy $\mathsf{T} x_e^{k-1} = x_e$. For every order $k \ge 3$, *every* nonzero fixed point
     $x_e \ne 0$ of any `odecoTensor` discrete-time system is unstable (arbitrarily small
     perturbations diverge in norm to $+\infty$), even when $0$ is locally super-attracting
     (`Papers.arxiv_2305_03875.unstable_of_ne_zero_fixedPoint_discDynStep_odecoTensor` and
     concrete $k = 4$ counterexample
     `Papers.arxiv_2305_03875.erratum3c_disc_nonzero_fixedPoint_counterexample` in
     `DiscreteDynamics.lean`; linear $k = 2$ shift invariance is proved in
     `Papers.arxiv_2305_03875.discDynIter_odecoTensor_two_sub_eq`).

---

### Minor Typographical Notes (Non-Substantive)

- **Property 3.2(3) (`main.tex:679`)**: writes $|\alpha_j \lambda_i^{\frac{1}{k-2}}| > 1$ with
  subscript $i$ on $\lambda_i$ for mode $j$; formalized with $\lambda_j$ in
  `tendsto_norm_atTop_discDynIter_odecoTensor_iff_abs_rpow` (with the $k = 2$ linear case proved
  separately in `tendsto_norm_atTop_discDynIter_odecoTensor_two_iff`).
- **Section 4.3 display (`main.tex:838, 845, 856`)**: in the rounded four-decimal display of the
  order-4 supersymmetric `odeco` tensor $\mathsf{B} = -2 u_0^{\otimes 4} - u_1^{\otimes 4}$ with
  $u_0 = (\frac{\sqrt{7}}{3}, -\frac{\sqrt{2}}{3})^\top$ and
  $u_1 = (\frac{\sqrt{2}}{3}, \frac{\sqrt{7}}{3})^\top$, the coefficient `-0.7036` in the ODE
  display (`main.tex:838`) rounds $-\frac{19}{27} \approx -0.7037$, the upper-right entry of the
  first slice (`main.tex:845`) reads `0.5534` for `0.5543` ($\frac{4\sqrt{14}}{27} \approx
  0.55432$), and the fourth slice header (`main.tex:856`) repeats $\mathsf{B}_{::11}$ for
  $\mathsf{B}_{::22}$; verified against exact entries and polynomial coefficients in
  `Papers.arxiv_2305_03875.example43Tensor_entries` and
  `Papers.arxiv_2305_03875.contDynRHS_example43Tensor`.

## Source & Attribution

- **Title**: *Kronecker Product of Tensors and Hypergraphs: Structure and Dynamics*
- **Author(s)**: Joshua Pickard, Can Chen, Cooper Stansbury, Amit Surana, Anthony M. Bloch, Indika Rajapakse
- **Copyright**: Copyright © 2024 Joshua Pickard, Can Chen, Cooper Stansbury, Amit Surana, Anthony M. Bloch, Indika Rajapakse (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.03875 (`arXiv:2305.03875v4`); DOI: https://doi.org/10.1137/23m1592547; *SIAM Journal on Matrix Analysis and Applications* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: Formalizes all 18 definitions, all 28 numbered properties, prose
  claims (entangled H-/Z-/M-eigenpair converse failure, subgroup/centro-/persymmetry, mode and
  multilinear rank bounds, linear $k = 2$ dynamics equivalence), and the exact planar degree-3
  polynomial stability system $\mathsf{B}$, $\mathsf{B} \otimes \mathsf{B}$, and
  $\mathsf{B} \otimes \mathsf{B} \otimes \mathsf{B}$ of Section 4.3 (including Footnote 3) inside
  `namespace Papers.arxiv_2305_03875`.
- **Empirical runtime sections**: Sections 4.1 and 4.2 (`main.tex:813–831` and Figure 2) report
  empirical MATLAB runtime comparisons for random 3rd-order tensors; the underlying algebraic
  factorizations they invoke (Properties 2.11, 2.15, and 2.18) are proved in Section 2, while
  hardware timing measurements are outside theorem scope.
- **Statement discrepancies**: Four statement discrepancies in `arXiv:2305.03875v4` (two-level
  block-Hankel/Toeplitz preservation in Property 2.9, a transposed index inequality in the proof
  prose of Property 2.17, the $(k-1)!$ normalization factor between combinatorial and tensor
  Kronecker hypergraphs for $k \ge 3$, and unweighted $k \ge 3$ `odeco` / zero-mode / nonzero
  discrete-time fixed-point subtleties in Properties 3.1, 3.2, and 3.9) are paired with compiling
  counterexamples and sharp amended theorems; see `## Formalization Notes`.

## Module Map

### Shared Library Prerequisite (`PaperLib`)

- `PaperLib/Combinatorics/Hypergraph/KroneckerProduct.lean`: Bijection-graph Kronecker product
  `Hypergraph.kroneckerProd` on set-based undirected hypergraphs `Hypergraph V`, commutativity and
  associativity isomorphisms, $k!$-fiber edge count $m n k!$, degree and regularity scaling,
  primal-graph commutation with `SimpleGraph.tensorProd`, and Cooper–Dutle adjacency, degree,
  signless Laplacian, and Laplacian hypermatrix Kronecker identities.

### Paper Formalization (`Papers/arxiv_2305_03875/` & `Papers/arxiv_2305_03875/`)

- `Papers/arxiv_2305_03875/TensorPreliminaries.lean` (Sections 2.1.1 & 2.2, Definitions 2.1–2.6,
  2.8, 2.13): $\ell_1$ and Frobenius norms, inner/outer/mode-matrix/Einstein products, fibers,
  slices, sub-tensors, block and row-major tensor Kronecker products, Z-eigenpairs, and two-mode
  contraction.
- `Papers/arxiv_2305_03875/TensorKroneckerAlgebra.lean` (Section 2.3, Properties 2.1–2.8):
  Kronecker product bilinearity and associativity, mixed mode-matrix, inner, outer, and Einstein
  products, separable $\ell_1$ and Frobenius norms, and fiber/slice/sub-tensor structure.
- `Papers/arxiv_2305_03875/TensorStructureAndSpectra.lean` (Sections 2.1.2, 2.4 & 2.5, Definitions
  2.7–2.10, Properties 2.9–2.13): Diagonal, block-banded, supersymmetric, upper/lower triangular,
  mode-stochastic, subgroup-symmetric, centrosymmetric, persymmetric, and block-Hankel/Toeplitz
  preservation (with single-level Hankel/Toeplitz counterexamples), plus H-, Z-, M-, and
  U-eigenpair Kronecker theorems and the Bell-state converse counterexample.
- `Papers/arxiv_2305_03875/TuckerAndCPD.lean` (Sections 2.1.3 & 2.6, Definition 2.11, Properties
  2.14–2.16): Tucker, Canonical Polyadic (CPD), CP-rank, and orthogonal symmetric decompositions of
  tensor Kronecker products.
- `Papers/arxiv_2305_03875/HOSVD.lean` (Sections 2.1.3 & 2.6, Property 2.17): Higher-Order SVD
  (all-orthogonality, well-conditioned and mode-permuted ordering, singular-value multiplicativity,
  mode unfolding ranks, HOSVD core slice rank equivalence, multilinear rank bounds, supersymmetric
  and matrix equalities, and order-3 strict submultiplicativity witness).
- `Papers/arxiv_2305_03875/TensorTrainDecomp.lean` (Sections 2.1.3 & 2.6, Definition 2.12,
  Property 2.18): Tensor Train decompositions (fiber outer-product sums, open-boundary evaluation
  bridge, and Kronecker rank multiplicativity).
- `Papers/arxiv_2305_03875/KroneckerHypergraphs.lean` (Sections 3.1.1 & 3.2, Definitions 3.1–3.3,
  3.5, Properties 3.3–3.7): Hypergraph adjacency tensors, degree vectors, H- and Z-eigenvector
  centrality, clique expansions, Kronecker hypergraph structure, $(k-1)!$ scaling counterexamples
  and repairs.
- `Papers/arxiv_2305_03875/OdecoAndContDynamics.lean` (Section 3.1.2, Definition 3.4 Part 1):
  Symmetric rank-one and orthogonally decomposable (`odeco`) tensors, unweighted $k \ge 3$
  hypergraph `odeco` obstruction, continuous-time homogeneous polynomial ODEs, modal decoupling,
  and closed-form scalar and vector flows.
- `Papers/arxiv_2305_03875/ContStabilityAndEquilibria.lean` (Section 3.1.2, Property 3.1): Global
  forward existence and boundedness, finite-time blow-up, asymptotic convergence, even- and
  odd-order classical Lyapunov stability, zero-mode counterexample, and equilibrium shift
  inheritance.
- `Papers/arxiv_2305_03875/DiscreteDynamics.lean` (Section 3.1.2, Definition 3.4 Part 2 & Property
  3.2): Discrete-time polynomial and hypergraph iterations, nonlinear ($k \ge 3$) and linear
  ($k = 2$) modal boundedness, convergence, and divergence criteria, open-ball super-attraction at
  $0$, fixed-point characterization, and instability of nonzero fixed points for $k \ge 3$.
- `Papers/arxiv_2305_03875/KroneckerDynamics.lean` (Sections 3.3 & 4.3, Properties 3.8–3.10):
  Discrete-time Kronecker trajectory factorization, continuous-time Kronecker stability reversal,
  discrete-time Kronecker stability preservation and combinatorial $k = 3$ threshold
  counterexample, and exact algebraic verification of the planar cubic system $\mathsf{B}$,
  $\mathsf{B} \otimes \mathsf{B}$, and $\mathsf{B} \otimes \mathsf{B} \otimes \mathsf{B}$.
