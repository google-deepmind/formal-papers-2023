# On the Approximate Solution of Integral Equations with Logarithmic Kernels Using the Third Kind of Chebyshev Polynomials (`arXiv:2307.09419v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of M. R. A. Sakran, *On the Approximate Solution of Integral Equations with Logarithmic Kernels Using the Third Kind of Chebyshev Polynomials* (`arXiv:2307.09419v1`, 2023).

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing the compiled source `main.tex` (`arXiv:2307.09419v1`, M. R. A. Sakran, *On the Approximate Solution of Integral Equations with Logarithmic Kernels Using the Third Kind of Chebyshev Polynomials*, 2023). Each item cites its exact compiled location, references a compiling Lean 4 counterexample on genuine carriers inside `namespace Papers.arxiv_2307_09419`, and points to the proved amended statement.

### 1. Boundary Mode $r = \nu$ in Eqs. (3), (18), and (21) (`main.tex`, Section 2, lines 62–68, 150–153, 171)

- **Compiled statement**: Eq. (3) expands $u_{i+1}(x) = \sum_{r=0}^{\nu} a_r^{(i+1)} V_r(\frac{2}{h_i}(x - x_i) - 1)$ through $r = \nu$ using the $\nu$-point trapezoidal pairing in Eq. (4), and Eqs. (18) and (21) correspondingly sum $c_{jk}$ and $b_{\nu k}$ through $r = \nu$.
- **Note**: Because $1 - \cos(0 \cdot \pi / \nu) = 0$, the discrete pairing in Eq. (4) samples only the $\nu$ collocation nodes $k = 1, \dots, \nu$. On this $\nu$-point grid, $V_{\nu-1}$ and $V_\nu$ are not orthogonal: `sum_doublePrime_weight_mul_V_pred_mul_V_self` (`Defs.lean`) proves that their weighted `doublePrimeSum` pairing equals $\nu \neq 0$. Including the $r = \nu$ mode therefore double-counts $V_{\nu-1}$ and breaks constant reproduction:
  - `chebThirdApprox_one_const_ne` (`Defs.lean`) proves that at $\nu = 1$ and $u \equiv 1$, Eq. (3) evaluates to $2 \neq 1$ at $x_0 + h$.
  - `sum_bWeight_one_ne_one` (`Scheme.lean`) proves that at $\nu = 1$, $\sum_{k=0}^{1} b_{1,k} = 0 \neq 1$.
- **Amended statements**: Truncating the expansion and quadrature sums to $0 \le r < \nu$ (`chebThirdApproxCorr`, `cMatrixEntryCorr`, `bWeightCorr`) yields exact collocation interpolation at $k = 1, \dots, \nu$ (`chebThirdApproxCorr_eval_colloc`), exact reproduction of all polynomials of degree $< \nu$ (`chebThirdApproxCorr_eq_of_degree_lt`), exact logarithmic product integration (`integral_log_mul_poly_eq_cMatrixCorr`), and exact polynomial quadrature (`integral_poly_eq_bWeightCorr`).

### 2. Parameter Scope in Lemma 3.2, Eq. (29) (`main.tex`, Section 3, lines 242–254)

- **Compiled statement**: For $j \in \mathbb{N} = \{1, 2, \dots\}$, Eq. (29) states a three-branch closed form for $\sum_{k=0}^{\nu}{''} \beta_k^j V_r(-\cos(k\pi/\nu))$ without restricting $r$ and $j$ relative to $\nu$ when $\nu \ge 2$ (and writes the branch conditions in comma shorthand $r \ge j, r = j \neq \nu$ and $r < j, r = j = \nu$).
- **Note**: Under discrete cosine orthogonality (`doublePrimeSum_cos_nat_mul`), frequencies differing by any multiple of $2\nu$ contribute to the sum. When $j > \nu + 1$ or $r > \nu$ (with $\nu \ge 2$), additional $2\nu$-multiples enter:
  - `chebLobattoMomentSum_two_four_zero_ne` (`LobattoMoments.lean`) proves that at $\nu = 2, j = 4, r = 0$, the sum equals $9/16$, whereas the third branch of Eq. (29) gives $35/64$.
  - `chebLobattoMomentSum_two_one_three_ne` (`LobattoMoments.lean`) proves that at $\nu = 2, j = 1, r = 3$, the sum equals $1$, whereas the $r > j$ branch of Eq. (29) gives $0$.
- **Amended statements**: `chebLobattoMomentSum_eq` (`LobattoMoments.lean`) proves the exact universal divisibility-indicator formula valid for all $1 \le \nu$, $1 \le j$, and $r \in \mathbb{N}_0$, and `chebLobattoMomentSum_paper_eq` proves the three-branch formula of Eq. (29) under $\nu = 1 \lor (r \le \nu \land j \le \nu + 1)$, which covers all indices $r \le \nu$, $j = n + 1 \le \nu$ needed in Section 3.

### 3. Logarithmic History & Kernel Bounds in Eqs. (25)–(26) (`main.tex`, Section 3, lines 208–226)

- **Compiled statement**: Assuming $X \le e$, lines 208–210 deduce $\ln(x_{ij} - s) \le 1$ and drop the logarithm from the history integrals, and Eq. (25) bounds the nodal error by $k_0 \sum_{l=0}^{i-1} h_l \int_0^1 |e_l(x_l + v h_l)|\,dv + k_0 |\rho_{ij}|$, where $\rho_{ij}$ in Eq. (26) omits $K(x_{ij}, s)$ inside the local integral difference.
- **Note**:
  1. When $0 < x_{ij} - s < e^{-1}$ (which occurs for small mesh steps even when $X \le e$), $\ln(x_{ij} - s) < -1$, so $|\ln(x_{ij} - s)| > 1$ and the product $\ln(x_{ij} - s) K(x_{ij}, s) e_l(s)$ can be positive and strictly larger than $k_0 |e_l(s)|$. `errata_log_le_one_not_abs` (`Examples.lean`) verifies this on $X = e^{-2} \le e$ with $N = 2$, $K \equiv 1$, $k_0 = 1$, and $e_0 \equiv -1$.
  2. Pointwise $|K(x, s)| \le k_0$ does not imply $|\int \ln(x - s) K(x, s) d(s)\,ds| \le k_0 |\int \ln(x - s) d(s)\,ds|$ when $d$ changes sign: `errata_rho_drop_kernel` (`Examples.lean`) exhibits $K(x, s) = 2s - 1$ ($|K| \le 1$ on $[0, 1]^2$) and $d(s) = 4s - 3$ with $\int_0^1 \ln(1 - s) d(s)\,ds = 0$ while $|\int_0^1 \ln(1 - s) K(1, s) d(s)\,ds| = 7/18 > 0$.
- **Amended statements**: `collocError_eq_of_isProductInt` (`LocalConsistency.lean`) establishes the exact nodal error decomposition retaining $s \mapsto K(x_{ij}, s) y(s)$ inside `localLogResidualCorr`, and `GlobalConvergence.lean` splits $|\ln(x_{ij} - s)|$ into a small near-diagonal integrable weight $\max(0, -\ln((x_{ij} - s)/\delta_0))$ and a bounded far-field weight, proving global convergence for arbitrary $X > 0$ without requiring $X \le e$ via `weakly_singular_log_discrete_gronwall`.

### 4. Omitted Binomial Factor in $\Omega(n)$, Eq. (32) (`main.tex`, Section 3, line 283)

- **Compiled statement**: Eq. (32) defines $\Omega(n) = \beta_j^{n+1} \sum_{\ell=0}^{n} \frac{(-1)^\ell}{(\ell + 1)^2} [(\ell + 1) \ln(h_i \beta_j) - 1]$ as the value of $\int_0^{\beta_j} \ln(h_i \Psi) (\beta_j - \Psi)^n\,d\Psi$.
- **Note**: Expanding $(\beta_j - \Psi)^n = \sum_{\ell=0}^{n} \binom{n}{\ell} (-\Psi)^\ell \beta_j^{n-\ell}$ contributes a binomial factor $\binom{n}{\ell}$ omitted in Eq. (32). At $n = 2, h_i = 1, \beta_j = 1$, `errata_omega_missing_binom` (`Examples.lean`) proves that $\int_0^1 \ln(t)(1 - t)^2\,dt = -11/18$ whereas Eq. (32) evaluates to $-31/36$.
- **Formalized statement**: `log_pow_sub_integral_eq` (`LocalConsistency.lean`) proves the exact identity including $\binom{n}{\ell}$, and `sum_beta_pow_mul_cMatrixEntryCorr_eq` / `sum_beta_pow_mul_cMatrixEntry_eq_of_le_sub_two` prove moment matching against this repaired $\Omega(n)$.

### 5. Local Consistency Order in Lemma 3.3, Eq. (30), and Global Order in Theorem 3.1, Eq. (38) (`main.tex`, Section 3, lines 256–359)

- **Compiled statements**: Lemma 3.3 claims $|\rho_{ij}| \le \mathcal{P} h^\nu$ under $f \in C^{\nu-1}(J)$ and $K \in C^{\nu-1}(\mathfrak{F})$ for the uncorrected matrix $c_{jk}$, and Theorem 3.1 deduces $\|e(x_{ij})\| = O(N^{-\nu})$ (using $h \le N^{-1}$ on line 358) for the discrete scheme of Eq. (20).
- **Note**:
  1. As `sum_beta_pow_mul_cMatrixEntry_sub_one_eq` (`LocalConsistency.lean`) shows, at $n = \nu - 1$ the uncorrected matrix $c_{jk}$ differs from $\Omega(\nu - 1)$ by $\frac{(-1)^\nu}{2^{2\nu - 1}} I_\nu(\cos(j\pi/\nu))$, which contains $\ln h_i$. Multiplying by $h_i^\nu$ yields $O(h_i^\nu |\ln h_i|)$ rather than $O(h_i^\nu)$: `errata_lemma3_3_uncorrected_c_nu1` and `errata_lemma3_3_uncorrected_c_nu2` (`Examples.lean`) prove that even for smooth solutions ($y \equiv 1$ at $\nu = 1$, and $y(x) = x$ at $\nu = 2$, with $K \equiv 0$), $|\rho_{0,\nu}|$ exceeds $\mathcal{P} h^\nu$ for small $h > 0$.
  2. In Eq. (20), applying the non-singular weights $b_{\nu k}$ directly to $\ln(x_{ij} - x_{lk}) K(x_{ij}, x_{lk}) u_{l+1, k}$ (combined with the $r = \nu$ mode in $b_{\nu k}$ and $c_{jk}$) prevents global convergence at $\nu = 1$: on the linear reformulation of Example 4.2 ($y(x) = x$, $K \equiv -1$, $X = 1$), `errata_theorem3_1_uncorrected_scheme` (`Examples.lean`) proves $|y(1) - u_{N, 1}| \ge 5/7$ for every $N \ge 8$.
  3. On general intervals $[0, X]$ with $X > 1$, the uniform mesh diameter is $X / N > N^{-1}$ (`errata_h_le_inv_N` in `Examples.lean`), so line 358 requires the scaled bound $h_{\max} \le c X / N$.
  4. Obtaining an $O(h^\nu)$ Lagrange remainder on both local and history subintervals requires $C^\nu$ regularity of $y$ on $[0, X]$ and $K$ on $[0, X]^2$ rather than $C^{\nu-1}$.
- **Amended statements**: For the degree-$< \nu$ product-integration collocation scheme `IsProductIntLinearChebyshevVIESol` under `ContDiffOn ℝ ν y (Set.Icc 0 X)` and `ContDiffOn ℝ ν (Function.uncurry K) (Set.Icc 0 X ×ˢ Set.Icc 0 X)`:
  - `localLogResidualCorr_step_bound` and `localLogResidualCorr_bound` (`LocalConsistency.lean`) prove $|\rho_{ij}^{\mathrm{corr}}| \le C h_i^{\nu + 1} (1 + |\ln h_i|) \le \mathcal{P} h_{\max}^\nu$.
  - `existsUnique_and_convergence_hMax_pow` and `convergence_of_hMax_le_const_div_N` (`GlobalConvergence.lean`) prove unique solvability and $\max_{i, j} |e_{i, j}| \le C h_{\max}^\nu$ / $\max_{i, j} |e_{i, j}| \le C N^{-\nu}$ across all mesh families satisfying $h_{\max} \le c X / N$, specialized to uniform (`convergence_uniformMesh`), quasi-uniform (`convergence_isQuasiUniformMesh`), and graded (`convergence_gradedMesh`) meshes, and instantiated on Example 4.2 (`example_4_2_convergence_uniformMesh`, `example_4_2_convergence_gradedMesh`).

## Source & Attribution

- **Title**: *On the Approximate Solution of Integral Equations with Logarithmic Kernels Using the Third Kind of Chebyshev Polynomials*
- **Author(s)**: M. R. A. Sakran
- **Copyright**: Copyright © 2023 M. R. A. Sakran (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09419 (`arXiv:2307.09419v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, propositions, convergence theorems, analytical benchmark solutions, and discrepancy counterexamples live inside `namespace Papers.arxiv_2307_09419` and are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproved conjecture hypotheses.

- **Exact algorithm & recurrence derivation (Sections 1–2)**: Formalizes weakly singular second-kind Volterra integral equations with logarithmic kernel (`IsLogVolterraSol`, `IsLinearLogVolterraSol`), general interval partitions (`MeshPartition`) and uniform, quasi-uniform, and graded meshes, Chebyshev–Lobatto collocation points, third- and fourth-kind Chebyshev polynomials (`Polynomial.Chebyshev.V`, `Polynomial.Chebyshev.W` from `PaperLib.Analysis.OrthogonalPolynomials.ChebyshevKinds`), closed-form shifted integrals $Q_r(\eta)$ and logarithmic moments $I_r(\eta)$ ($r = 0, 1, 2, 3$), the five-term recurrence relation (Eq. (10)), the collocation matrix $C$, quadrature weights $b_{\nu k}$, and step-by-step unique solvability via Banach's contraction theorem.
- **Convergence analysis & statement repairs (Section 3)**: Formalizes both the literal scheme formulas (`chebThirdApprox`, `cMatrixEntry`, `bWeight`, `IsDiscreteChebyshevVIESol`, `IsDiscreteLinearChebyshevVIESol`) and the repaired degree-$< \nu$ product-integration collocation scheme (`chebThirdApproxCorr`, `cMatrixEntryCorr`, `bWeightCorr`, `IsProductIntLinearChebyshevVIESol`), proving local consistency $O(h_{\max}^\nu)$ (`localLogResidualCorr_bound`) and global nodal convergence $O(h_{\max}^\nu)$ and $O(N^{-\nu})$ across uniform, quasi-uniform, and graded mesh sequences (`convergence_hMax_pow`, `convergence_of_hMax_le_const_div_N`, `convergence_uniformMesh`, `convergence_isQuasiUniformMesh`, `convergence_gradedMesh`). Detailed statement discrepancies and their compiling counterexamples are documented in `## Formalization Notes`.
- **Numerical examples boundary (Section 4)**: Proves the exact analytical solutions $y(x) = \sqrt{x}$ for Example 4.1 (`example_4_1_sol`) and $y(x) = x$ for Example 4.2 (`example_4_2_sol`, `example_4_2_linear_sol`), and instantiates the repaired $O(N^{-\nu})$ uniform- and graded-mesh convergence theorems on Example 4.2 (`example_4_2_convergence_uniformMesh`, `example_4_2_convergence_gradedMesh`, covering $\nu = 4$ in Table 3). Empirical floating-point error tables (Tables 1–3) and the informal $O((\nu + 1)^3)$ operation-count remark in Section 2 are non-theorem numerical commentary outside formal theorem scope.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2307_09419/` | Umbrella module exporting the formalization |
| `Papers/arxiv-2307.09419/Defs.lean` | Eqs. (1)–(4), mesh partitions and families, Chebyshev–Lobatto nodes, discrete third-kind Chebyshev orthogonality, and exact degree-$< \nu$ polynomial reproduction |
| `Papers/arxiv-2307.09419/LogIntegrals.lean` | Eqs. (6)–(16), polynomial antiderivative of $W_r$, closed forms for $Q_r(\eta)$ and $I_0, \dots, I_3$, and the five-term recurrence for $I_r(\eta)$ |
| `Papers/arxiv-2307.09419/LobattoMoments.lean` | Lemma 3.1 (Eqs. (27)–(28)), nonuniform weakly singular logarithmic discrete Grönwall inequality, and Lemma 3.2 (Eq. (29)) universal and scoped weighted Chebyshev–Lobatto moments |
| `Papers/arxiv-2307.09419/Scheme.lean` | Eqs. (5), (17)–(18), (20)–(21), exact product integration and quadrature for `cMatrixEntryCorr` and `bWeightCorr`, discrete Volterra schemes, and contraction-based unique solvability |
| `Papers/arxiv-2307.09419/LocalConsistency.lean` | Eqs. (19), (23)–(26), exact nodal error equation, repaired $\Omega(n)$ binomial moment identity (Eq. (32)), moment matching (Eq. (36)) and $n = \nu - 1$ boundary discrepancy (Eq. (37)), and amended Lemma 3.3 local consistency bounds |
| `Papers/arxiv-2307.09419/GlobalConvergence.lean` | Uniform $s$-derivative bounds, near-diagonal / far-field logarithmic kernel splitting, and amended Theorem 3.1 global $O(h_{\max}^\nu)$ and $O(N^{-\nu})$ convergence on uniform, quasi-uniform, and graded meshes |
| `Papers/arxiv-2307.09419/Examples.lean` | Examples 4.1 and 4.2 exact solutions, Example 4.2 convergence instantiations, and compiling counterexamples for `## Formalization Notes` |
