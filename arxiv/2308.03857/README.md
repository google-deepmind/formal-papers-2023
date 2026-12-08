# Degrees in Random $m$-ary Hooking Networks (`arXiv:2308.03857v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kiran R. Bhutani, Ravi Kalpathy, and Hosam Mahmoud, *Degrees in random
$m$-ary hooking networks* (`arXiv:2308.03857v1`, published in *Compositionality*, Volume 5 (2023),
DOI `10.32408/compositionality-5-6`).

All compiled mathematical definitions, multigraph hooking constructions, spectral theorems, Pólya
urn bridges, strong laws, multivariate Gaussian central limit theorems, unary and binary worked
examples, and Appendix covariance calculations are formalized and proved under standard Lean axioms.
Several typographical and algebraic discrepancies in the published text (omitted $1/(m-s)$ active
degree-density factors in `Thm:strong` and Section 5.4, $(m+1)k$ vs. $mk$ dimensioning and omitted
$n$ in CLT centering, Example 4.1's `D_{n,2} = n Y_{n,1}` typo, Section 5.3 degenerate unary
covariance sign flips and Remark 5.1, and the Appendix line 2065 misprint) are both formally
refuted via explicit counterexamples on genuine carriers and proved in sharp repaired form; see
[Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Degrees in random $m$-ary hooking networks*
- **Author(s)**: Kiran R. Bhutani, Ravi Kalpathy, Hosam Mahmoud
- **Copyright**: Copyright © 2023 Kiran R. Bhutani, Ravi Kalpathy, Hosam Mahmoud (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.03857 (`arXiv:2308.03857v1`); DOI: https://doi.org/10.32408/compositionality-5-6; Compositionality, Volume 5 (2023) (August 9, 2023)   compositionality:13525
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- [Papers/arxiv_2308_03857/](Papers/arxiv_2308_03857/): Top-level export re-exporting all eight
  paper modules under `Papers.arxiv_2308_03857`.
- [Defs.lean](Papers/arxiv_2308_03857/Defs.lean): Connected seed multigraph carrier `HookingSeed` (built on `Graph V E`
  supporting self-loops and parallel edges), explicit multigraph fusion `HookingSeed.hookGraph`,
  and deterministic urn/degree trajectory states `HookingState`, `hookingStep`, and
  `ValidHookingTrajectory`.
- [ReplacementMatrix.lean](Papers/arxiv_2308_03857/ReplacementMatrix.lean): Block matrices `blockH`, `blockHPrime`, full
  $(mk) \times (mk)$ replacement matrix `replacementMatrix`, balance factor `balanceFactor`,
  pathwise identity $\mathbf{X}_n = \mathbf{A}^T \mathbf{Y}_n + \mathbf{X}_0$, explicit closed-form
  inverse transpose `(Aᵀ)⁻¹` (`replacementMatrixTransposeInv`), and Example 3.1.
- [Seeds.lean](Papers/arxiv_2308_03857/Seeds.lean): Concrete seed multigraphs (`triangleSeed`, `loopedK4Seed`, `pawSeed`,
  `pathTwoSeed`, `duplicateDegreeSeed`, `singletonSeed`), admissible degree collisions
  (`Rem:duplicate`, `Subsec:unarydegen`), and pathwise tenability (`exists_activeCount_pos`,
  `singletonSeed_step_virtualVec_eq_zero`).
- [Spectrum.lean](Papers/arxiv_2308_03857/Spectrum.lean): Block-similarity computation of the characteristic polynomial of
  `A` and `Aᵀ` (`Tab:eigenvalues`, `Eq:unary`), determinant and Footnote 1 invertibility
  criterion (`¬(m = 1 ∧ τ₀ = 2)`), zero-sum hyperplane Hurwitz spectral gap `z.re ≤ -1`, and
  closed-form falling-factorial principal eigenvector `principalEigenvector` (`Eq:recalgorithm`,
  `Eq:topblock`) with nondegeneracy equivalence `(∀ p, 0 < v₁ p) ↔ 1 < mult i`.
- [NetworkProcess.lean](Papers/arxiv_2308_03857/NetworkProcess.lean): Growing random multigraph trajectory `NetworkHistory`,
  exact vertex degree equivalence (`NetworkHistory.card_filter_degree_eq`), uniform active-position
  Markov kernel `hookingStepKernel`, and Ionescu–Tulcea trajectory probability measure
  `hookingNetworkMeasure`.
- [LimitLaws.lean](Papers/arxiv_2308_03857/LimitLaws.lean): Certification of `IsBalancedPolyaUrnProcess` on
  `hookingNetworkMeasure`, affine degree-to-urn bridge (`degreeMapMatrix`, `degreeMapOffset`),
  strong laws for `Xₙ`, `Yₙ`, and `Dₙ` (`Thm:strong`), Example 4.1 (`P₂`), multivariate Gaussian
  CLTs (`Thm:CLT`), Corollary 5.1 (`Cor:unarynondegen`), degenerate unary limit vanishing, and
  counterexample disproofs for `Thm:strong`, `Thm:CLT`, and Example 4.1.
- [UnaryExamples.lean](Papers/arxiv_2308_03857/UnaryExamples.lean): Unary hook conservation and eventual fusion
  (Section 5.1), nondegenerate unary `loopedK4Seed` (`Fig:admit`, Section 5.2), degenerate unary
  `pawSeed` (`Fig:degen`, Section 5.3, `Eq:Yn1`–`Eq:Yn3`), and disproofs for uncentered CLTs
  (`Eq:Smythe`, Sections 5.2–5.3), non-PSD printed covariance matrices (`6 × 6` and `4 × 4`), and
  Remark 5.1.
- [BinaryExample.lean](Papers/arxiv_2308_03857/BinaryExample.lean): Binary `loopedK4Seed` (`m = 2`, Section 5.4 and
  Appendix `Eq:appendix`), verification of the 10 continuous Lyapunov equations, `4 × 4`
  `Q₄` and `Q_Y`, full `6 × 6` positive-semidefinite degree covariance `Σ₆`, explicit 4-step Figure 3
  (`Fig:extended`) witness, and disproofs for Section 5.4 and Appendix line 2065.

In addition, the reusable balanced multicolor Pólya urn theory underlying Section 2 (Athreya–Karlin
strong law, continuous-time Hurwitz Lyapunov equation and uniqueness for `Σ_c`, and Smythe/Janson
multivariate Gaussian CLT on the zero-sum hyperplane) is formalized in shared `PaperLib` modules:
- `PaperLib.Probability.MarkovChain.PolyaUrn.Basic`
- `PaperLib.Probability.MarkovChain.PolyaUrn.Lyapunov`
- `PaperLib.Probability.MarkovChain.PolyaUrn.StrongLaw`
- `PaperLib.Probability.MarkovChain.PolyaUrn.CentralLimitTheorem`

## Paper-to-Lean Correspondence

| Source Reference (`main.tex`) | Mathematical Content | Lean Declaration(s) |
| :--- | :--- | :--- |
| Sec. 1, `Fig:triangle` (L130–260, L333–335) | Triangle seed $K_3$ and vertex counts $\tau_n = 2n + 3$ | `triangleSeed`, `triangleSeed_vertexCounts` |
| Sec. 1.1, `Fig:virtual` (L320–440) | Seed multigraph, multigraph fusion $G_{n-1} \to G_n$, $K_4$ with two self-loops | `HookingSeed`, `HookingSeed.hookGraph`, `HookingSeed.vertexCount`, `loopedK4Seed` |
| Sec. 1.1, `Fig:extended` (L442–657) | 4-step binary network grown from `loopedK4Seed` | `loopedK4Seed_binary_fig_extended_witness` |
| Sec. 1.3 `Subsec:notation` (L688–716) | Falling factorials $(x)_r$, distinct seed degrees, admissible degrees $d_j + sh$ | `fallingFactorial`, `HookingSeed.admissibleDegree` |
| Sec. 2 `Sec:Polya`, `Eq:Athreya`, `Eq:Mahmoud21` (L722–834) | Balanced tenable Pólya urns, Athreya–Karlin SLLN, Lyapunov covariance equation | `BalancedPolyaUrn`, `IsBalancedPolyaUrnProcess.tendsto_inv_smul_ae`, `urnAsymptoticCov_lyapunov`, `eq_urnAsymptoticCov_of_lyapunov` |
| Sec. 2 `Eq:Smythe` (L807–812) | Multivariate Gaussian CLT for Pólya urns (repaired with $n$ before $\lambda_1 \mathbf{v}_1$; literal unscaled formula refuted) | `IsBalancedPolyaUrnProcess.tendstoInDistribution_inv_sqrt_sub_gaussian`, `eq_smythe_uncentered_disproof` |
| Sec. 3 `Rem:duplicate` (L885–903) | Admissible degree collisions $d_1 + h = d_2$ | `duplicateDegreeSeed`, `duplicateDegreeSeed_admissibleDegree_collision`, `NetworkHistory.card_filter_degree_eq` |
| Sec. 3 (L904–997) | Block replacement matrix $\mathbf{A}$, $\mathbf{H}_k$, $\mathbf{H}'_k$, balance $\theta = m\tau_0 - m - 1$ | `blockH`, `blockHPrime`, `replacementMatrix`, `replacementMatrix_rowSum` |
| Example 3.1 (L1002–1014) | Ternary ($m=3$) replacement matrix for `loopedK4Seed` | `example_ternary_replacementMatrix` |
| Sec. 3.1 `Eq:unary`, `Tab:eigenvalues` (L1015–1159) | Characteristic polynomial and eigenvalues of $\mathbf{A}$ and $\mathbf{A}^T$ | `charpoly_blockHPrime_sub_one`, `charpoly_replacementMatrix`, `charpoly_replacementMatrix_transpose` |
| Sec. 3.2 `Eq:recalgorithm`, `Eq:topblock` (L1160–1245) | Principal eigenvector $\mathbf{v}_1$ via falling factorials and positivity criterion | `topSegment`, `principalEigenvector`, `sum_principalEigenvector`, `replacementMatrix_transpose_mulVec_principalEigenvector`, `forall_principalEigenvector_pos_iff` |
| Sec. 4 Footnote 1 (L1261–1265) | Invertibility of $\mathbf{A}^T$ iff $(m, \tau_0) \neq (1, 2)$ | `balanceFactor_eq_zero_iff`, `isUnit_det_replacementMatrix_transpose_iff` |
| Sec. 4 `Thm:strong`, `Eq:XnYn`, `Eq:Yn` (L1266–1356) | Affine urn equations and strong law for $\mathbf{D}_n$ (repaired with $1/(m-s)$; unscaled limit refuted) | `ValidHookingTrajectory.virtualVec_eq_transpose_mulVec_drawVec_add`, `drawVec_eq_inv_mulVec_virtualVec_sub`, `ae_tendsto_inv_smul_degreeVec`, `thm_strong_unscaled_formula_disproof` |
| Sec. 4 `Rem:noinverse`, Example 4.1 (L1357–1371) | Non-invertible unary $P_2$ ($\mathbf{A} = [0]$) pathwise counts and SLLN (typo $D_{n,2}=n Y_{n,1}$ refuted) | `pathTwoSeed`, `pathTwoSeed_replacementMatrix_eq_zero`, `pathTwoSeed_unary_state_eq`, `pathTwoSeed_unary_ae_tendsto`, `example41_linear_relation_disproof` |
| Sec. 4 `Thm:CLT` (L1373–1403) | Joint multivariate Gaussian CLT for $\mathbf{D}_n$ in $(m+1)k$ dimensions (generalized to all invertible seeds; $mk$-dim/uncentered form refuted) | `tendstoInDistribution_inv_sqrt_sub_degreeVec`, `thm_clt_dimension_and_centering_disproof` |
| Sec. 5.1 `Cor:unarynondegen` (L1417–1453) | Unary SLLN, CLT, nondegeneracy iff $1 < n_i$, and degenerate hook fusion | `limitDegreeVec_unary_active`, `limitDegreeVec_unary_inactive`, `corollary_unary_slln`, `corollary_unary_clt`, `unary_nondegenerate_iff`, `unary_degenerate_hook_conservation`, `unary_degenerate_hook_ae_eventually_inactive` |
| Sec. 5.2 `Fig:admit` (L1454–1561) | Nondegenerate unary `loopedK4Seed` pathwise equations, SLLN, $4 \times 4$ CLT, uncentered disproof | `loopedK4Seed_unary_covs`, `loopedK4Seed_unary_pathwise_relations`, `loopedK4Seed_unary_plain_slln_and_clt`, `loopedK4Seed_unary_clt_uncentered_disproof` |
| Sec. 5.3 `Subsec:unarydegen`, `Fig:degen`, Remark 5.1 (L1562–1826) | Degenerate unary `pawSeed` SLLN, `Eq:Yn1`–`Eq:Yn3`, repaired $6 \times 6$ and $4 \times 4$ CLTs, $D_{n,3}$ CLT, disproofs of printed matrices and Remark 5.1 | `pawSeed_unary_covs`, `pawSeed_unary_pathwise_relations`, `pawSeed_unary_6d_and_draw_slln_clt`, `pawSeed_unary_plain_slln_and_clt`, `pawSeed_printed_6x6_not_posSemidef`, `pawSeed_printed_4x4_not_posSemidef`, `pawSeed_remark51_disproof`, `pawSeed_unary_clt_uncentered_disproof` |
| Sec. 5.4 `Subsec:binary`, Appendix `Eq:appendix` (L1827–2079) | Binary `loopedK4Seed` 10 Lyapunov equations, $Q_4$, $Q_Y$, $\Sigma_6$, SLLN/CLT, Appendix identities, disproofs of printed $(60,30,10,5,2,1)/21$, uncentered CLT, and line 2065 | `loopedK4Binary_lyapunov_ten_equations`, `loopedK4Seed_binary_covs`, `loopedK4Binary_appendix_cov_entries`, `loopedK4Seed_binary_plain_slln_and_clt`, `loopedK4Seed_binary_pathwise_relations`, `loopedK4Seed_binary_printed_limit_disproof`, `loopedK4Seed_binary_clt_uncentered_disproof`, `loopedK4Seed_binary_line2065_disproof` |

Section 6 (`Concluding remarks`, lines 1896–1902) summarizes Theorems 4.1 and 4.2 without stating
additional mathematical claims.

## Formalization Notes

This document records statement discrepancies found while formalizing Kiran R. Bhutani, Ravi
Kalpathy, and Hosam Mahmoud, *Degrees in random $m$-ary hooking networks* (`arXiv:2308.03857v1`,
`main.tex`). Every item below concerns a literal display or prose
claim in `arXiv:2308.03857v1` that fails as written under the paper's standing assumptions; each
is formally refuted under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on
the paper's canonical multigraph/urn carriers and proved in sharp repaired form.

---

### 1. Omitted $1 / (m - s)$ Active-Block Scaling in Theorem 4.1 and Section 5.4

- **Source locations**:
  - `main.tex:1281–1288`
  - `main.tex:1851–1858`
- **Discrepancy**: In Theorem 4.1, the active blocks ($s = 0, \dots, m - 1$) of $\mathbf{D}^*$
  are printed as $\alpha_m \frac{(m-1)_s}{(m\tau_0 - 2)_s} \mathbf{y}_1$, which gives the
  limiting virtual-node counts $\lambda_1 \mathbf{v}_1$ rather than the degree counts
  $D_{n, d_j + sh} = X_{n, j + sk} / (m - s)$ stated in the paper at `main.tex:1253` and
  `main.tex:1310` (and used in the Appendix at `main.tex:1955`). Because of this omission, in
  Section 5.4 (`m = 2`, `loopedK4Seed`, $\tau_0 = 4$), the printed limit vector
  $\frac{1}{21}(60, 30, 10, 5, 2, 1)^T$ has coordinate sum $\frac{36}{7} \neq 3 = \tau_0 - 1$,
  violating vertex conservation ($3n + 4$ total vertices after $n$ hookings).
- **Disproofs**:
  - `Papers.arxiv_2308_03857.thm_strong_unscaled_formula_disproof` (`LimitLaws.lean`): proves on
    `loopedK4Seed` ($m = 2$) that the unscaled formula equals $\frac{1}{21}(60, 30, 10, 5, 2, 1)^T$,
    sums to $36/7 \neq \tau_0 - 1$, differs from the true limit, and cannot be the almost-sure
    limit of $n^{-1} \mathbf{D}_n$.
  - `Papers.arxiv_2308_03857.loopedK4Seed_binary_printed_limit_disproof` (`BinaryExample.lean`):
    analogous disproof directly for the Section 5.4 plain-degree vector.
- **Repaired formalization**:
  - `Papers.arxiv_2308_03857.limitDegreeVec`, `Papers.arxiv_2308_03857.sum_limitDegreeVec_eq`
    (proving $\sum \mathbf{D}^* = \tau_0 - 1$ for all $m \ge 1, \tau_0 \ge 2$), and
    `Papers.arxiv_2308_03857.ae_tendsto_inv_smul_degreeVec` (`LimitLaws.lean`) incorporate the
    $1/(m - s)$ factor on active blocks $0 \le s < m$, yielding the repaired Section 5.4 limit
    $\frac{1}{21}(30, 15, 10, 5, 2, 1)^T$ in `Papers.arxiv_2308_03857.loopedK4Seed_binary_plain_slln_and_clt`
    (`BinaryExample.lean`).

### 2. Dimension $mk$ vs. $(m + 1)k$ and Omitted Factor $n$ in CLT Centering

- **Source locations**:
  - `main.tex:808`
  - `main.tex:1391–1402`
  - `main.tex:1548` (Section 5.2), `1805` (Section 5.3), `1870`
    (Section 5.4)
- **Discrepancy**:
  1. Theorem 4.2 states the limiting normal distribution as $\mathcal{N}(\mathbf{0}_{mk}, \mathbf{\Sigma}_{mk})$
     and its proof refers to "the $mk$ components of $\mathbf{D}_n$", whereas $\mathbf{D}_n$ has
     $(m + 1)k$ components ($j \in [k]$, $s \in \{0, \dots, m\}$).
  2. The centering displays at lines 808, 1548, 1805, and 1870 omit the factor $n$ before the
     mean vector (writing $\mathbf{X}_n - \lambda_1 \mathbf{v}_1$ or $\mathbf{D}_n - \mathbf{D}^*$
     instead of $\mathbf{X}_n - n \lambda_1 \mathbf{v}_1$ or $\mathbf{D}_n - n \mathbf{D}^*$, even
     though line 1391 includes $n$ in $\mathbf{D}_n - n \mathbf{D}^*$). Because $n^{-1} \mathbf{X}_n$
     and $n^{-1} \mathbf{D}_n$ converge a.s. to nonzero limits, subtracting a constant $c$ and
     scaling by $n^{-1/2}$ diverges to $\infty$ in norm and cannot converge in distribution.
- **Disproofs**:
  - `Papers.arxiv_2308_03857.thm_clt_dimension_and_centering_disproof` (`LimitLaws.lean`): proves
    $(m+1)k \neq mk$ for all seeds and $m$, and refutes convergence in distribution of
    $n^{-1/2}(\mathbf{D}_n - c)$ for every constant vector $c$ on `loopedK4Seed` ($m = 2$).
  - `Papers.arxiv_2308_03857.eq_smythe_uncentered_disproof`,
    `Papers.arxiv_2308_03857.loopedK4Seed_unary_clt_uncentered_disproof`,
    `Papers.arxiv_2308_03857.pawSeed_unary_clt_uncentered_disproof` (`UnaryExamples.lean`), and
    `Papers.arxiv_2308_03857.loopedK4Seed_binary_clt_uncentered_disproof` (`BinaryExample.lean`).
- **Repaired formalization**: `Papers.arxiv_2308_03857.tendstoInDistribution_inv_sqrt_sub_degreeVec`
  (`LimitLaws.lean`) in full dimension $(m+1)k$ with centering $n \mathbf{D}^*$ (moreover holding
  for every invertible $m$-ary network without assuming nondegeneracy), together with
  `ProbabilityTheory.IsBalancedPolyaUrnProcess.tendstoInDistribution_inv_sqrt_sub_gaussian`
  (`PaperLib/Probability/MarkovChain/PolyaUrn/CentralLimitTheorem.lean`) and the corrected
  Section 5 examples.

### 3. Linear Relation Typo in Example 4.1 ($P_2$, $m = 1$)

- **Source location**: `main.tex:1370`
- **Discrepancy**: For the unary path $P_2$ ($m = 1, \tau_0 = 2$), the text prints
  $D_{n,2} = n Y_{n,1}$ alongside $D_{n,2}/n \to 1$. In fact, one vertex saturates at every step,
  so $D_{n,2} = Y_{n,1} = n$ pathwise (at $n = 2$, $D_{2,2} = 2 \neq 4 = 2 Y_{2,1}$).
- **Disproof**: `Papers.arxiv_2308_03857.example41_linear_relation_disproof` (`LimitLaws.lean`).
- **Repaired formalization**: `Papers.arxiv_2308_03857.pathTwoSeed_unary_state_eq` and
  `Papers.arxiv_2308_03857.pathTwoSeed_unary_ae_tendsto` (`LimitLaws.lean`).

### 4. Sign Flips in Section 5.3 Degenerate Unary Covariances and Remark 5.1

- **Source location**: `main.tex:1757–1826`
- **Discrepancy**: On the paw seed (`pawSeed`, $m=1$), solving for $g_{3,5}$ and $g_{3,6}$ in
  `main.tex:1757–1763` reverses signs, yielding $g_{3,5} = -1/9$ and $g_{3,6} = 1/9$ instead of
  $g_{3,5} = 1/9$ and $g_{3,6} = -1/9$. Substituting these flipped entries into the $6 \times 6$
  matrix $\mathbf{G}$ (`main.tex:1776–1783`) and collapsing $D_{n,3} = \hat{D}_{n,3} + \tilde{D}_{n,3}$
  produces a $4 \times 4$ matrix (`main.tex:1814–1818`) whose $(3,3)$ and $(3,4)$ entries vanish,
  leading to Remark 5.1's claim (`main.tex:1819–1826`) that $n^{-1}\mathrm{Var}[D_{n,3}] \to 0$ and
  $D_{n,3}$ behaves deterministically. Neither printed matrix is positive semidefinite; in fact,
  $D_{n,3} = Y_{n,1} + 2 Y_{n,2} + 1$ pathwise and $n^{-1}\mathrm{Var}[D_{n,3}] \to 4/9 > 0$.
- **Disproofs**:
  - `Papers.arxiv_2308_03857.pawSeed_printed_6x6_not_posSemidef` (`UnaryExamples.lean`): proves
    the printed $6 \times 6$ matrix is not positive semidefinite (witnessed by $u = (0,1,1,0,1,0)$).
  - `Papers.arxiv_2308_03857.pawSeed_printed_4x4_not_posSemidef` (`UnaryExamples.lean`): proves
    the printed $4 \times 4$ matrix is not positive semidefinite (witnessed by $u = (0,1,1,0)$).
  - `Papers.arxiv_2308_03857.pawSeed_remark51_disproof` (`UnaryExamples.lean`): proves the
    exact pathwise identity $D_{n,3} = Y_{n,1} + 2 Y_{n,2} + 1$, asymptotic variance $4/9 \neq 0$,
    and non-convergence of $n^{-1/2}(D_{n,3} - \frac{4}{3}n)$ to the degenerate law
    $\mathcal{N}(0, 0)$.
- **Repaired formalization**: `Papers.arxiv_2308_03857.pawSeed_unary_covs`,
  `Papers.arxiv_2308_03857.pawSeed_unary_pathwise_relations`,
  `Papers.arxiv_2308_03857.pawSeed_unary_6d_and_draw_slln_clt`, and
  `Papers.arxiv_2308_03857.pawSeed_unary_plain_slln_and_clt` (`UnaryExamples.lean`), establishing
  the rank-$1$ positive semidefinite covariance $\frac{1}{9} u_6 u_6^T$ for $u_6 = (0,1,-1,0,-1,1)$,
  the $4 \times 4$ rank-$1$ covariance $\frac{1}{9} u_4 u_4^T$ for $u_4 = (0,1,-2,1)$, and the
  $1$-dimensional CLT $n^{-1/2}(D_{n,3} - \frac{4}{3}n) \to \mathcal{N}(0, 4/9)$.

### 5. Misprinted Appendix Equation (`main.tex:2065`)

- **Source location**: `main.tex:2065`
- **Discrepancy**: Restating the second component of `\label{Eq:appendix}` (`main.tex:2025`), line
  2065 prints $X_{n,2} = 2 Y_{n,1} + 2 Y_{n,1} + 2 Y_{n,1} + 2$ instead of
  $X_{n,2} = 2 Y_{n,1} + 2 Y_{n,3} + 2 Y_{n,4} + 2$.
- **Disproof**: `Papers.arxiv_2308_03857.loopedK4Seed_binary_line2065_disproof`
  (`BinaryExample.lean`), constructing a $1$-step history with $\mathbf{Y}_1 = (1,0,0,0)$ and
  $X_{1,2} = 4 \neq 8$.
- **Repaired formalization**: `Papers.arxiv_2308_03857.loopedK4Seed_binary_pathwise_relations`
  (`BinaryExample.lean`) verifies the true identity from `main.tex:2025` along all valid
  histories.

---

### Minor Typographical Notes (Formalized Without Separate Disproofs)

- `main.tex:949`: writes $\mathbf{H}_{1,k}$ for $\mathbf{H}_{1,2} = (m-1)\mathbf{I}_k$ (line 933).
- `main.tex:1072`: prints $\mathbf{0}_k'$ for $\mathbf{0}_k$ in the $(2,1)$ block after column addition.
- `main.tex:1324`: writes $n_j$ inside the summation index for $X_{n,i}$ instead of $n_i$ (the full
  matrix relation $\mathbf{X}_n = \mathbf{A}^T \mathbf{Y}_n + \mathbf{X}_0$ at line 1328 uses the
  exact replacement matrix from Section 3).
- `main.tex:1343`: in the proof of `\label{Thm:strong}`, writes $Y_{n, j + mk}$ instead of
  $Y_{n, j + (m - 1)k}$ for the saturated count $D_{n, d_j + mh}$ (since $\mathbf{Y}_n$ is
  defined at `main.tex:1316–1318` as an $mk$-vector indexed by $j + sk$ for $j \in [k]$ and
  $0 \le s \le m - 1$). Formalized with the exact index in
  `Papers.arxiv_2308_03857.ValidHookingTrajectory.inactiveCount_eq_drawCount` (`Defs.lean`) and
  `Papers.arxiv_2308_03857.NetworkHistory.inactiveCount_eq_drawCount` (`NetworkProcess.lean`).
- `main.tex:1531`: prints $\mathrm{Var}[D_{n,3}] = \mathrm{Var}[X_{n,1}] = 1/9$ in prose, omitting
  the $\lim_{n \to \infty} n^{-1}$ scaling factor (which appears as $1/\sqrt{n}$ in the displayed CLT
  at `main.tex:1542–1561`).
- `main.tex:1642`: invokes Corollary 5.1 (`\label{Cor:unarynondegen}`, stated for nondegenerate
  unary networks) on the degenerate `pawSeed` example; `Papers.arxiv_2308_03857.corollary_unary_slln`
  and `corollary_unary_clt` (`LimitLaws.lean`) cover all invertible unary networks (`3 ≤ τ₀`)
  without requiring nondegeneracy.
- `main.tex:1745`: labels $\lim_{n\to\infty} n^{-1}\mathrm{Cov}[\hat{D}_{n,2}, D_{n,4}]$ as
  $g_{2,5}$ instead of $g_{2,6}$ (the resulting entry $1/9$ matches $g_{2,6}$ in $\mathbf{G}$), and
  `main.tex:1795` writes $g_{2,2} + g_{4,4} + g_{2,4}$ instead of $g_{2,2} + g_{4,4} + 2 g_{2,4}$
  (both equal $1/9$ since $g_{2,4} = 0$).
- `main.tex:2048` and `2077`: give the limiting covariances of $(D_{n,10}, D_{n,13})$ and
  $(D_{n,6}, D_{n,13})$ matching the full $6 \times 6$ matrix (`main.tex:1887–1894`), whereas
  `main.tex:2075` writes $D_{n,9}, D_{n,10}$ (which by symmetry equals $\mathrm{Cov}[D_{n,10}, D_{n,9}]$).
  All entries are verified identically in `Papers.arxiv_2308_03857.loopedK4Binary_appendix_cov_entries`
  (`BinaryExample.lean`).
