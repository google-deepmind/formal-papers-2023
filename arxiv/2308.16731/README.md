# Global Non-Convex Polynomial Optimization over the Hypercube (`arXiv:2308.16731v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`) of Pierre-David Letourneau, Dalton Jones, Matthew
Morse, and M. Harper Langston, *"An Efficient Framework for Global Non-Convex Polynomial
Optimization over the Hypercube"*, `arXiv:2308.16731v2`.

## Formalization Notes

Mathematical discrepancies identified in the compiled preprint of Pierre-David Letourneau, Dalton
Jones, Matthew Morse, and M. Harper Langston, *"An Efficient Framework for Global Non-Convex
Polynomial Optimization over the Hypercube"*, `arXiv:2308.16731v2`
(`main.tex`). Each item cites the exact compiled location in
`arXiv:2308.16731v2`, explains the mathematical discrepancy, and references both the compiling Lean
counterexample on genuine carriers and the sharp amended theorem.

---

### 1. Disjunctive vs. Universal Component Condition in Corollary A.9

- **Compiled source location (`arXiv:2308.16731v2`)**: Appendix A,
  Corollary A.9 (`main.tex` lines 742–764), together with the
  single-component converse sketch in the proof of Theorem 2.3 (`main.tex` lines 820–837).
- **Note**: The first sentence of Corollary A.9 states that an element
  $\mu = \mu^{(0)} + \mu^{(1)} \in \mathcal{S}_2$ is a global minimum of
  $\min_{\nu \in \mathcal{S}_2} \int p\,\mathrm{d}\nu$ *if and only if either* (1)
  $\alpha^{(0)} \neq 0$ and $\frac{1}{\alpha^{(0)}}\mu^{(0)}$ is a local minimum, *or* (2)
  $\alpha^{(1)} \neq 0$ and $\frac{1}{\alpha^{(1)}}\mu^{(1)}$ is a local minimum. When both
  components have strictly positive mass ($\alpha^{(0)}, \alpha^{(1)} > 0$), local (or even global)
  optimality of a single normalized component does not force the second component to be optimal:
  for $D = 1$, $d = 2$, $p(x) = x_1^2$ on $[-1, 1]$, $\mu^{(0)} = \frac{1}{2}\delta_0$, and
  $\mu^{(1)} = \frac{1}{2}\delta_1$, we have $\mu \in \mathcal{S}_2$ and $\alpha^{(0)} = \frac{1}{2}
  \neq 0$ with $\frac{1}{\alpha^{(0)}}\mu^{(0)} = \delta_0$ globally (hence locally) optimal of
  value $0$, whereas $\int p\,\mathrm{d}\mu = \frac{1}{2} > 0$, so $\mu$ is neither globally nor
  locally optimal. Notably, the second sentence of Corollary A.9 (`main.tex` lines 759–762), the
  equal-value proof identity (`main.tex` line 774), and the statement of
  Theorem 2.3 (`main.tex` lines 219–224, *"for any $l \in \{0, 1\}$ and
  $\alpha^{(l)} \neq 0$"*) already state the universal condition over *every* $l$ with
  $\alpha^{(l)} \neq 0$.
- **Lean counterexamples**:
  - `Papers.arxiv_2308_16731.counterexample_cor_descentmeasure_or`
    ([`DescentPaths.lean`](Papers/arxiv_2308_16731/DescentPaths.lean))
  - `Papers.arxiv_2308_16731.counterexample_thm_globalmin_exists`
    ([`GlobalOptimality.lean`](Papers/arxiv_2308_16731/GlobalOptimality.lean))
- **Sharp amended statements**:
  - `Papers.arxiv_2308_16731.isMinOn_measureMixtureSet_two_iff_forall_isTVLocalMinOn`,
    `Papers.arxiv_2308_16731.measurePolyObj_scaledProductMeasure_eq_sInf_of_isMinOn`, and
    `Papers.arxiv_2308_16731.exists_isTVLocalMinOn_scaledProductMeasure_of_isMinOn`
    ([`DescentPaths.lean`](Papers/arxiv_2308_16731/DescentPaths.lean))
  - `Papers.arxiv_2308_16731.isMinOn_momentImageSet_two_iff_isLocalMinOn_of_singleSlot`,
    `Papers.arxiv_2308_16731.isMinOn_momentImageSet_two_iff_forall_isLocalMinOn`,
    `Papers.arxiv_2308_16731.isMinOn_momentReformFeasible_two_iff` (`L = 2`), and
    `Papers.arxiv_2308_16731.isMinOn_momentReformFeasible_iff_forall_localMin` (`L ≥ 2`)
    ([`GlobalOptimality.lean`](Papers/arxiv_2308_16731/GlobalOptimality.lean))

---

### 2. Representing-Measure / Flatness Hypothesis in the Appendix B Tail-Truncation Lemma

- **Compiled source location (`arXiv:2308.16731v2`)**: Appendix B.2.1 (*Constraint simplification*,
  unnumbered Lemma, `main.tex` lines 975–1017).
- **Note**: For $2L > d \ge 0$, the lemma assumes only that the truncated 1D sequence
  $\{\mu_k\}_{k=0}^{2L}$ satisfies $\mathcal{M}_L(\mu) \succeq 0$ and $|\mu_k| \le 1$ for
  $0 \le k \le 2L$, and asserts $\sum_{j=0}^d p_j \mu_j = \int p(x)\,\mathrm{d}\mu(x) =
  \int_{[-1-\alpha, 1+\alpha]} p(x)\,\mathrm{d}\mu(x) + \epsilon(\alpha, L)$ by invoking 1D
  Gaussian quadrature on $\mathcal{M}_L(\mu) \succeq 0$. While strict positive definiteness
  $\mathcal{M}_L(\mu) \succ 0$ or Curto–Fialkow flatness guarantees a finitely atomic representing
  measure, a singular non-flat positive semidefinite Hankel matrix need not admit any representing
  nonnegative Borel measure on $\mathbb{R}$: at $L = 2$, the sequence $\mu = (1, 0, 0, 0, 1)$ has
  $\mathcal{M}_2(\mu) = \mathrm{diag}(1, 0, 1) \succeq 0$ and $|\mu_k| \le 1$ for all $0 \le k \le 4$,
  yet $\int x^2\,\mathrm{d}\nu = 0$ forces $x = 0$ $\nu$-a.e. and hence $\int x^4\,\mathrm{d}\nu = 0
  \neq 1$. Whenever $\mu$ is represented by a finite Borel measure with
  $\int x^{2L}\,\mathrm{d}\mu \le 1$ (in particular, under the Curto–Fialkow flat condition
  `Optimization.SumOfSquares.IsFlatMomentMatrix L 1`), the tail bound holds even without the
  prefactor $d + 1$.
- **Lean counterexample**:
  - `Papers.arxiv_2308_16731.hankelMatrix_nonflat_counterexample`
    ([`TailAndChebyshev.lean`](Papers/arxiv_2308_16731/TailAndChebyshev.lean))
- **Sharp amended statements**:
  - `Papers.arxiv_2308_16731.abs_integral_poly_sub_setIntegral_Icc_le_sharp` (bound without
    $d + 1$), `Papers.arxiv_2308_16731.abs_integral_poly_sub_setIntegral_Icc_le` (with the
    $d + 1$ prefactor), and
    `Papers.arxiv_2308_16731.exists_atomic_tail_truncation_of_isFlatMomentMatrix`
    ([`TailAndChebyshev.lean`](Papers/arxiv_2308_16731/TailAndChebyshev.lean)).

---

### 3. Componentwise vs. Product-Mass Normalization in Optimal Location Extraction (Appendix B.1)

- **Compiled source location (`arXiv:2308.16731v2`)**: Appendix B.1 (*Optimal Location*
  and Algorithm 2, `main.tex` lines 934–957).
- **Note**: Equations (B.13)–(B.14) and Algorithm 2 divide each 1D marginal first moment
  $\mu^{(l)}_{i,1}$ by the full $D$-fold zeroth-moment product $\prod_{j=1}^D \mu^{(l)}_{j,0}$:
  $x_i^* = \mu^{(l)}_{i,1} / \prod_{j=1}^D \mu^{(l)}_{j,0}$. Because $\mu^{(l)}_i = c_i \delta_{x_i^*}$
  is a 1D marginal with mass $c_i = \mu^{(l)}_{i,0}$ and first moment $\mu^{(l)}_{i,1} = c_i x_i^*$,
  dividing by $\prod_{j=1}^D \mu^{(l)}_{j,0}$ recovers $x_i^*$ only when $\prod_{j \neq i}
  \mu^{(l)}_{j,0} = 1$ (for instance at $i = 1$ under the Burer–Monteiro normalization
  $\mu^{(l)}_{2,0} = \dots = \mu^{(l)}_{D,0} = 1$ of the Burer–Monteiro reformulation, or for
  all $i$ when the total component weight is $1$); when $D = 2$ and $\mu^{(l)}_1 = \frac{1}{2}\delta_1$,
  $\mu^{(l)}_2 = \delta_1$ (component weight $w_l = \frac{1}{2}$), dividing $\mu^{(l)}_{2,1} = 1$ by
  $w_l = \frac{1}{2}$ yields $2$ rather than $1$. Dividing each coordinate by its own zeroth moment
  $\mu^{(l)}_{i,1} / \mu^{(l)}_{i,0}$ recovers $x_i^*$ whenever $\prod_{j=1}^D \mu^{(l)}_{j,0} \neq 0$.
- **Lean counterexample**:
  - `Papers.arxiv_2308_16731.extractPoint_unnormalized_counterexample`
    ([`AlgorithmDetails.lean`](Papers/arxiv_2308_16731/AlgorithmDetails.lean))
- **Sharp amended statements**:
  - `Papers.arxiv_2308_16731.extractCoord_eq_of_scaled_dirac` and
    `Papers.arxiv_2308_16731.extractPoint_zero_eq_of_unit_tail_dirac`
    ([`AlgorithmDetails.lean`](Papers/arxiv_2308_16731/AlgorithmDetails.lean)).

---

### 4. Missing $\frac{1}{2}$ Prefactor in the Displayed Chebyshev Product Identity (Appendix B.2.3)

- **Compiled source location (`arXiv:2308.16731v2`)**: Appendix B.2.3 (*Choice of polynomial
  basis*, `main.tex` line 1043).
- **Note**: Line 1043 displays the Chebyshev product identity as
  $T_m(x) T_n(x) = T_{m+n}(x) + T_{|m-n|}(x)$, omitting the factor $\frac{1}{2}$ (at $m = n = 1$
  and $x = 1$, $T_1(1) T_1(1) = 1 \neq 2 = T_2(1) + T_0(1)$), whereas the Chebyshev moment-matrix
  entry formula immediately above it (`main.tex` line 1039) includes the exact $\frac{1}{2}$
  prefactor.
- **Lean counterexample**:
  - `Papers.arxiv_2308_16731.chebyshevProduct_missing_half_counterexample`
    ([`TailAndChebyshev.lean`](Papers/arxiv_2308_16731/TailAndChebyshev.lean))
- **Sharp amended statement**:
  - `Papers.arxiv_2308_16731.chebyshevMomentMatrix_integral_eq`
    ([`TailAndChebyshev.lean`](Papers/arxiv_2308_16731/TailAndChebyshev.lean)), proved from
    `Polynomial.Chebyshev.eval_T_mul_eval_T_nat_real`
    ($T_m(x) T_n(x) = \frac{1}{2}(T_{m+n}(x) + T_{|m-n|}(x))$).

---

### 5. Burer–Monteiro Reformulation and Augmented Lagrangian Discrepancies (Appendix B)

- **Compiled source location (`arXiv:2308.16731v2`)**: Appendix B (*Algorithm*,
  the Burer–Monteiro reformulation, the augmented Lagrangian, and the
  primal/dual subproblem displays, `main.tex` lines 870–911).
- **Discrepancies**:
  1. **Omitted total unit-mass constraint in the Burer–Monteiro reformulation (`main.tex`
     lines 870–879)**: The product-moment reformulation (`main.tex` lines 201–208)
     imposes $\sum_{l=1}^L \prod_{i=1}^D \mu^{(l)}_{i,0} = 1$. After fixing $\mu^{(l)}_{i,0} = 1$
     for $i = 2, \dots, D$ and requiring $\mu^{(l)}_{1,0} \ge 0$, the total-mass constraint
     reduces to $\sum_{l=1}^L \mu^{(l)}_{1,0} = 1$ (which accounts for the trailing $+1$ in the
     constraint count $K = L \cdot D ((d+1)^2 + d^2 + 1) + 1$ on `main.tex` line 881), but this
     constraint is omitted from the Burer–Monteiro display. Without
     $\sum_{l=1}^L \mu^{(l)}_{1,0} = 1$, taking $\mu^{(1)}_1 = c\,\delta_0$ ($c \ge 0$),
     $\mu^{(l)}_1 = 0$ ($l \ge 2$), and $\mu^{(l)}_i = \delta_0$ ($i \ge 2$) satisfies every
     displayed constraint of the Burer–Monteiro reformulation while giving objective
     $-c \to -\infty$ on $p(x) = -1$ (whose true minimum on $[-1, 1]^D$ is $-1$).
  2. **Truncated moment-vector dimension (`main.tex` lines 872 and 884)**: The minimization
     domain is written $\mu \in \mathbb{R}^{(d+1) \times D \times L}$ rather than
     $\mu \in \mathbb{R}^{(2d+1) \times D \times L}$; each 1D truncated moment vector
     $\mu^{(l)}_i = (\mu^{(l)}_{i,0}, \dots, \mu^{(l)}_{i,2d})$ has length $2d + 1$ in order to
     define the $(d+1)\times(d+1)$ Hankel matrix $\mathcal{M}_d(\mu^{(l)}_i)$ and the
     $d \times d$ localizing matrix $\mathcal{M}_{d-1}(\mu^{(l)}_i; 1 - x_i^2)$.
  3. **Unconstrained augmented Lagrangian unbounded below for $D \ge 3$ (`main.tex` line 902)**:
     Line 902 asserts of the unconstrained primal subproblem
     $\min_{\mu, \{R_i^{(l)}, S_i^{(l)}\}} \mathcal{L}_\gamma(\mu, \{R^{(l)}, S^{(l)}\}; \lambda)$
     that *"Thanks to the penalty term, this is an unconstrained optimization problem with an
     objective that is bounded below."* For any $D \ge 3$ and $d \ge 1$ — even for the degree-$1$
     polynomial $p(x) = x_1 \in \mathbb{P}_{D, d}$ (e.g., at $D = 3, d = 1, L = 1$) — the $D$-fold
     product-moment objective $\sum_{\mathbf{n}} p_{\mathbf{n}} \phi_{\mathbf{n}}(\mu) =
     \mu^{(1)}_{1,1} \prod_{i=2}^D \mu^{(1)}_{i,0}$ grows as $M^D$ in $\mu$, whereas the
     Burer–Monteiro equality constraints $c_k(\mu, R, S, t)$ are affine in $\mu$ so the quadratic
     penalty $\frac{\gamma}{2} \sum_k c_k^2$ grows only quadratically in $\mu$. At $D = 3, d = 1,
     L = 1$ with $p(x) = x_1 \in \mathbb{P}_{3, 1}$, along $\mu^{(1)}_1 = (0, -M, 0)$,
     $\mu^{(1)}_2 = \mu^{(1)}_3 = (M, 0, 0)$, $R = S = t = 0$, we have
     $\mathcal{L}_\gamma(x_M; \lambda) = -M^3 + O(M^2) \to -\infty$ as $M \to +\infty$ for
     every $\gamma \in \mathbb{R}$ and every $\lambda$. Restricting the primal minimization to any
     domain $U$ containing the equality-feasible locus (such as the canonical moment box
     `bmMomentBox D d L = {x | ∀ l i k, |μ l i k| ≤ 1}`) restores boundedness below and admits
     genuine saddle points for $D \ge 3$.
  4. **Scalar vs. vector dual gradient-ascent update (`main.tex` line 909)**: Line 908 states
     $\lambda_{\mathrm{next}} = \lambda_{\mathrm{current}} + \gamma\,\nabla_\lambda \mathcal{L}_\gamma(\mu, \{R_i^{(l)}, S_i^{(l)}\}; \lambda)$
     (exact, since $\nabla_\lambda \mathcal{L}_\gamma = c(\mu, \{R_i^{(l)}, S_i^{(l)}\}) \in \mathbb{R}^K$),
     but line 909 writes $\lambda_{\mathrm{current}} + \gamma \sum_{k=1}^K c_k^2(\mu, \{R_i^{(l)}, S_i^{(l)}\})$,
     replacing the vector gradient $c \in \mathbb{R}^K$ by the scalar $\sum_{k=1}^K c_k^2$.
- **Lean counterexamples**:
  - `Papers.arxiv_2308_16731.bmUnnormalized_unbounded_counterexample` and
    `Papers.arxiv_2308_16731.bmAugLag_unbounded_below_counterexample`
    ([`AlgorithmDetails.lean`](Papers/arxiv_2308_16731/AlgorithmDetails.lean))
- **Sharp amended statements**:
  - `Papers.arxiv_2308_16731.IsBurerMonteiroFeasible`,
    `Papers.arxiv_2308_16731.bmEqConstraints`,
    `Papers.arxiv_2308_16731.bmMomentBox`,
    `Papers.arxiv_2308_16731.bmEqConstraints_eq_zero_subset_bmMomentBox`,
    `Papers.arxiv_2308_16731.image_momentReformObj_bmEqConstraints_eq`,
    `Papers.arxiv_2308_16731.sInf_momentReformObj_bmEqConstraints_eq_polyMinValue`,
    `Papers.arxiv_2308_16731.isGlobalMinOn_of_saddlePoint_eqAugLag`,
    `Papers.arxiv_2308_16731.isGlobalMin_momentReformObj_of_saddlePoint_bmAugLag`,
    `Papers.arxiv_2308_16731.isGlobalMin_momentReformObj_of_saddlePoint_bmAugLag_bmMomentBox`,
    `Papers.arxiv_2308_16731.exists_saddlePoint_bmAugLag_bmMomentBox_dimThree`, and
    `Papers.arxiv_2308_16731.eqAugLag_dualStep`
    ([`AlgorithmDetails.lean`](Papers/arxiv_2308_16731/AlgorithmDetails.lean)).

## Source & Attribution

- **Title**: *An Efficient Framework for Global Non-Convex Polynomial Optimization over the Hypercube*
- **Authors**: Pierre-David Letourneau, Dalton Jones, Matthew Morse, and M. Harper Langston
- **Source**: [https://arxiv.org/abs/2308.16731](https://arxiv.org/abs/2308.16731) (`arXiv:2308.16731v2`, 2023-08-31; staged in `main.tex`)
- **Copyright**: Copyright © 2023 Pierre-David Letourneau, Dalton Jones, Matthew Morse, and M. Harper Langston, retained under the Creative Commons license below.
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The original preprint is licensed without warranties of any kind as set forth in Section 5 of the CC BY 4.0 license ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv-2308.16731/` (and [`Papers/arxiv_2308_16731/`](Papers/arxiv_2308_16731/)), together with this `README.md`, are an AI-generated formalization adapted from `arXiv:2308.16731v2` by translating its mathematical definitions, statements, benchmark families, and proofs into machine-checked Lean 4. No endorsement by, or affiliation with, the original authors or Qualcomm Technologies Inc. is implied.

## Mathematical Scope

- **Package modules**: [`Papers/arxiv_2308_16731/`](Papers/arxiv_2308_16731/) (`Papers.arxiv_2308_16731`).
- **Mathematical coverage**:
  - **Sections 1–2 & Appendix A ([`Defs.lean`](Papers/arxiv_2308_16731/Defs.lean), [`MeasureExtension.lean`](Papers/arxiv_2308_16731/MeasureExtension.lean), [`DescentPaths.lean`](Papers/arxiv_2308_16731/DescentPaths.lean), [`GlobalOptimality.lean`](Papers/arxiv_2308_16731/GlobalOptimality.lean))**: All mathematical definitions, classical functional-analytic and univariate sum-of-squares pillars (Powers–Reznick / Fekete, Marcel Riesz cone extension, compact Hausdorff Riesz–Markov–Kakutani existence and uniqueness, bounded linear extension, Stone–Weierstrass polynomial density), product-measure moment extension (Proposition 2.1), total-variation continuity and surjectivity of the truncated moment map $\zeta : \mathcal{S}_L \to \mathcal{F}_L$ (Proposition A.6), moment-versus-measure global and local equivalence (Corollary A.7), global minimum equivalence between $\min_{[-1,1]^D} p$ and the semidefinite product-moment reformulation (Theorem 2.2), factorized measure-space descent paths (Proposition A.8), and local-to-global optimality characterizations on $\mathcal{S}_2$ (Corollary A.9), on $\mathcal{F}_2$, and on the finite-dimensional product-moment parameter space for both $L = 2$ (Theorem 2.3) and $L \ge 2$.
  - **Section 3 & Appendix B ([`Examples.lean`](Papers/arxiv_2308_16731/Examples.lean), [`AlgorithmDetails.lean`](Papers/arxiv_2308_16731/AlgorithmDetails.lean), [`TailAndChebyshev.lean`](Papers/arxiv_2308_16731/TailAndChebyshev.lean), [`GlobalOptimality.lean`](Papers/arxiv_2308_16731/GlobalOptimality.lean))**: Exact analytic global minimizers and uniqueness on $[-1, 1]^D$ for every dimension $D \ge 1$ on both non-convex Chebyshev benchmark families $f_D$ (Numerical Example 1, exact minimum $-2$ at $0$) and $g_D$ (Numerical Example 2, exact minimum at $t_* = (-3 - \sqrt{2057}) / 64 \in (-0.75555, -0.75553)$ with value in $(-1.3912, -1.3911)$), end-to-end instantiations of Theorem 2.3 on both $f_D$ and $g_D$, full-rank Burer–Monteiro factorization equivalence ($A \succeq 0 \iff \exists R,\, A = R R^\top$), normalized rescaling and full-problem equivalence between the product-moment SDP reformulation and the $K = L \cdot D ((d+1)^2 + d^2 + 1) + 1$ equality-constrained Burer–Monteiro system (including unboundedness when the unit-mass constraint $\sum_l \mu^{(l)}_{1,0} = 1$ is omitted and containment inside `bmMomentBox`), equality-constrained augmented Lagrangian saddle-point optimality over any primal domain containing the feasible locus (with an explicit $D = 3$ unbounded-below counterexample on the unconstrained space and a non-degenerate $D = 3$ saddle-point witness on `bmMomentBox`) and dual gradient-ascent step, unique-minimizer location extraction, the tail-moment truncation bound (with Curto–Fialkow flat moment specialization), and Hankel-plus-Toeplitz Chebyshev moment matrices.
  - **Out-of-scope empirical material**: Empirical C/C++ wall-clock runtime measurements, relative-error plots, and L-BFGS / Wolfe line-search parameter tables in Section 3 and Appendix B.2.4–B.2.6 are numerical experiments rather than formal mathematical theorems.
- **Statement discrepancies**: Five statement discrepancies in `arXiv:2308.16731v2` (the disjunctive `or` phrasing in Corollary A.9 vs. universal quantification over $l$, the representing-measure / flatness hypothesis in the Appendix B.2.1 tail-truncation lemma, componentwise vs. product-mass normalization in Appendix B.1 location extraction, a missing $\frac{1}{2}$ prefactor in the displayed Chebyshev product identity in Appendix B.2.3, and the omitted unit-mass constraint $\sum_l \mu^{(l)}_{1,0} = 1$, $D \ge 3$ unconstrained augmented-Lagrangian unboundedness, and moment-dimension / dual-step display typos in Appendix B) are documented with compiling counterexamples and sharp amended theorems in `## Formalization Notes`.

## Module Architecture & Section Mapping

| Module | Lines | Compiled Source Sections (`arXiv:2308.16731v2`) | Mathematical Contents |
|:--- | ---: |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2308_16731/Defs.lean) | 1,412 | Sec. 1.2, Sec. 2 | `hypercube D`, `polyMinValue`, 1D Hankel & `1 - x^2` localizing matrices (`momentMatrixOneD`, `localizingMatrixBoxOneD`), `IsMomentReformFeasible`, `momentReformObj`, `$\mathcal{F}_L$` (`momentImageSet`), `$\mathcal{S}_L$` (`measureMixtureSet`), and total-variation Lipschitz map `momentMapζ` |
| [`MeasureExtension.lean`](Papers/arxiv_2308_16731/MeasureExtension.lean) | 1,212 | Sec. 2.1, App. A (Prop. 2.1, Thm. 2.2, Thm. A.1–Cor. A.7) | Fekete representation $p = f^2 + (1 - X^2) g^2$, Riesz extension, Riesz–Markov–Kakutani, BLT, Weierstrass density, Proposition 2.1 product-measure extension, Proposition A.6, Corollary A.7, and Theorem 2.2 |
| [`DescentPaths.lean`](Papers/arxiv_2308_16731/DescentPaths.lean) | 995 | App. A (Prop. A.8, Cor. A.9) | Factorized $(1-t)^{1/D}$ / $t^{1/D}$ descent paths in $\mathcal{S}_2$ with negative derivative and `tvDist ≤ 2 t` (Proposition A.8), universal local-to-global equivalence on $\mathcal{S}_2$ (Corollary A.9), and disjunctive-converse counterexample |
| [`GlobalOptimality.lean`](Papers/arxiv_2308_16731/GlobalOptimality.lean) | 979 | Sec. 2.1, Sec. 3, App. A (Thm. 2.3 & $L \ge 2$ remark) | Elimination of single-slot spurious local minima, Theorem 2.3 (`L = 2`), $\mathcal{F}_2$, and $L \ge 2$ local-to-global characterizations, `∃ l` converse counterexample, and benchmark instantiations on `exampleOnePoly D` and `exampleTwoPoly D` |
| [`Examples.lean`](Papers/arxiv_2308_16731/Examples.lean) | 662 | Sec. 3.1–3.2 (Numerical Examples 1 & 2) | Benchmark polynomials $f_D$ and $g_D$ in `MvPolynomial (Fin D) ℝ`, degree bounds, trigonometric/algebraic expansions, and unique global minimizers on $[-1, 1]^D$ for all $D \ge 1$ |
| [`AlgorithmDetails.lean`](Papers/arxiv_2308_16731/AlgorithmDetails.lean) | 1,466 | App. B.1 (Algorithm & Optimal Location) | Burer–Monteiro $R R^\top$ & full-problem equivalence, `bmMomentBox`, domain-restricted augmented Lagrangian saddle-point optimality, $D = 3$ unboundedness counterexample & saddle-point witness, and optimal location extraction |
| [`TailAndChebyshev.lean`](Papers/arxiv_2308_16731/TailAndChebyshev.lean) | 530 | App. B.2 (Constraint Simplification & Polynomial Basis) | Sharp tail-moment truncation bound, Curto–Fialkow flat specialization, non-flat Hankel witness, and Hankel-plus-Toeplitz Chebyshev moment matrices |
| [`Papers/arxiv_2308_16731/`](Papers/arxiv_2308_16731/) | 201 | Umbrella | Re-exports all seven modules under `namespace Papers.arxiv_2308_16731` |

## Reused Mathematical Infrastructure

- **Truncated compact-interval & box product-measure moments**: [`PaperLib/Probability/Moments/TruncatedIntervalMoment.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/Moments/TruncatedIntervalMoment.lean) (`MeasureTheory.truncMomentMatrix`, `MeasureTheory.IsTruncIntervalMomentPSD`, `MeasureTheory.exists_measure_Icc_negOne_one_of_truncMomentMatrix_posSemidef`, `ProbabilityTheory.exists_pi_measure_Icc_negOne_one_of_truncMomentMatrix_posSemidef`).
- **Markov–Lukács, Gram matrices & Curto–Fialkow flat truncation**: `PaperLib.Optimization.SumOfSquares.MarkovLukacs`, `PaperLib.Optimization.SumOfSquares.GramMatrix`, `PaperLib.Optimization.SumOfSquares.FlatTruncation`.
- **Chebyshev bases & compact Riesz–Markov–Kakutani**: `PaperLib.Analysis.OrthogonalPolynomials.ChebyshevBasis`, `TauCeti.MeasureTheory.Integral.RieszMarkovKakutani.Compact`.

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2308_16731'
lake exe axioms --module 'Papers.arxiv_2308_16731'
```
