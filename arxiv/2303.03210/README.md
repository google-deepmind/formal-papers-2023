# Some Inequalities for Norms in $\mathbb{R}^n$ and $\mathbb{C}^n$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Stefan Gerdjikov and Nikolai Nikolov
- **Source**: `arXiv:2303.03210v1` (2023-03-06; published in *Monatshefte für Mathematik*, DOI `10.1007/s00605-024-02004-7`)
- **Umbrella module**: `Papers.arxiv_2303_03210` (`Papers/arxiv_2303_03210/`)
- **Axiom foundation**: Verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`); zero imported megatheorems and zero open-conjecture hypotheses.

## Formalization Notes

**Paper**: Stefan Gerdjikov and Nikolai Nikolov, *Some inequalities for norms in $\mathbb{R}^n$ and $\mathbb{C}^n$*, `arXiv:2303.03210v1` (2023-03-06; published in *Monatshefte für Mathematik*, DOI `10.1007/s00605-024-02004-7`).

During the Lean 4 formalization of `main.tex` (`arXiv:2303.03210v1`) under standard Lean axioms, two statement discrepancies were identified and resolved with standing-assumption-compliant counterexamples and sharp amended theorems inside `namespace Papers.arxiv_2303_03210`.

---

### 1. Completeness Hypothesis in Lemma 1(1)

- **Source location**: `main.tex` (`arXiv:2303.03210v1`), Section 2, lines 195–208 and 217–225 (`Lemma 1(1)`).
- **Note**: Section 2 assumes that $V$ is a real or complex vector space equipped with an inner product $\langle \cdot, \cdot \rangle : V \times V \to \mathbb{F}$ ($\mathbb{F} \in \{\mathbb{R}, \mathbb{C}\}$), without restricting $V$ to be finite-dimensional or complete (finite dimensionality is introduced in Section 3 at line 258). Under these standing assumptions, `Lemma 1(1)` states that every norm $f : V \to \mathbb{R}^+$ bounded on the unit sphere $\mathbb{S}_1 \subset V$ admits a subset $U \subseteq V$ such that $f(v) = \sup_{u \in U} |\langle v, u \rangle|$ for all $v \in V$. At lines 219–221, the proof deduces from boundedness of the Hahn–Banach extension $L_v$ that $L_v(u) = \langle u, v^* \rangle$ for some $v^* \in V$, which requires the Fréchet–Riesz representation theorem and therefore completeness of $V$. On an incomplete pre-Hilbert space, bounded linear functionals come from vectors in the completion $\widehat{V} \setminus V$ and need not be representable inside $V$.
- **Counterexample in Lean**: In `Papers/arxiv_2303_03210/DualCounterexample.lean` (`namespace Papers.arxiv_2303_03210.IncompleteCounterexample`):
  - `finsuppSubspace`: the dense incomplete inner product subspace of finitely supported sequences inside real $\ell^2(\mathbb{N})$ (`not_completeSpace_finsuppSubspace`).
  - `counterexampleNorm`: the restriction to `finsuppSubspace` of $\sup_{m \in \mathbb{N}} |\langle \cdot, y^{(m)} \rangle|$ where $y^{(m)}_k = 2^{-(m+1)(k+1)} \in \ell^2(\mathbb{N})$.
  - `eq_zero_of_counterexampleNorm_eq_zero` and `bddAbove_sphere_counterexampleNorm`: verify that `counterexampleNorm` is a positive-definite norm on `finsuppSubspace` bounded above by $1$ on the unit sphere.
  - `not_exists_eq_sSup_norm_inner_counterexampleNorm`: proves that no subset $U \subseteq \text{finsuppSubspace}$ satisfies $\text{counterexampleNorm}(v) = \sup_{u \in U} |\langle v, u \rangle|$ for all $v \in \text{finsuppSubspace}$.
- **Amended statements**:
  - `Papers.arxiv_2303_03210.exists_eq_sSup_norm_inner` (`Papers/arxiv_2303_03210/DualSeminorms.lean`): proves the dual representation on any complete inner product space `[CompleteSpace V]` over `[RCLike 𝕜]` for every sphere-bounded seminorm (returning a nonempty bounded set $U$).
  - `Papers.arxiv_2303_03210.exists_eq_sSup_norm_inner_of_finiteDimensional` (`Papers/arxiv_2303_03210/DualSeminorms.lean`): proves the unconditional dual representation on every finite-dimensional inner product space `[FiniteDimensional 𝕜 V]`, covering all applications in Sections 3–5. (By contrast, `Lemma 1(2)` requires neither completeness nor Hilbert bases and holds on every inner product space via `Papers.arxiv_2303_03210.norm_inner_mul_le_of_isMaxOn_sphere`.)

---

### 2. Quadratic Factor $\alpha c^2 c_1^2$ in the Section 5 Transfer Proposition

- **Source location**: `main.tex` (`arXiv:2303.03210v1`), Section 5, lines 640–691 (unlabeled proposition following Corollary 10).
- **Note**: Given orthonormal bases $(b_1, \dots, b_n)$ and $(e_1, \dots, e_n)$ in nondecreasing $f$-order with $f(e_i)/c \le f(b_i) \le c f(e_i)$ ($c \ge 1$), $(b_1, \dots, b_n)$ satisfying $P_f(c_1)$ (written $H_f(c_1)$ in lines 647–689), and $\alpha \ge 1$ such that $\forall i \neq j,\, \exists \alpha_{i,j}$ with $|\alpha_{i,j}| < \alpha$ and $\langle e_i - b_i, e_j - \alpha_{i,j} b_j \rangle = 0$, the proposition asserts that $(e_1, \dots, e_n)$ satisfies $P_f(\alpha c^2 c_1)$. In the proof, lines 660–662 write
  $$f(b_i) \ge \frac{f(e_i)}{c} = \frac{c_1 f(e_i)}{c c_1} \ge \frac{1}{c} \sum_{j=1}^n |\langle e_i, b_j \rangle| f(b_j),$$
  dropping the factor $c_1$ from the denominator $c c_1$ when applying $c_1 f(e_i) \ge \sum_{j=1}^n |\langle e_i, b_j \rangle| f(b_j)$. Retaining that factor gives $\alpha c^2 c_1 f(b_i) \ge \sum_{j=1}^n |\langle b_i, e_j \rangle| f(e_j)$, which combines with the second application of $P_f(c_1)$ at lines 682–683 to yield $P_f(\alpha c^2 c_1^2)$.
- **Counterexample in Lean**: In `Papers/arxiv_2303_03210/TransferCounterexample.lean` (`namespace Papers.arxiv_2303_03210.TransferCounterexample`):
  - On `EuclideanSpace 𝕜 (Fin 3)` (`[RCLike 𝕜]`, specialized to both $\mathbb{R}^3$ and $\mathbb{C}^3$), let $b$ be the standard orthonormal basis and let $e_j = b_j - \frac{2}{3}(b_0 + b_1 + b_2)$ (`householderBasis`) be the symmetric orthogonal Householder reflection basis, so $\langle e_i - b_i, e_j - (-1) b_j \rangle = 0$ for all $i \neq j$.
  - Let `counterexampleNorm` be $f(v) = \max\bigl(\max_i |\langle b_i, v \rangle|,\, \max_j |\langle e_j, v \rangle|,\, \frac{3}{5}\sum_i |\langle b_i, v \rangle|\bigr)$, which is a positive-definite norm (`eq_zero_of_counterexampleNorm_eq_zero`) satisfying $f(b_i) = f(e_j) = 1$ for all $i, j$ (`c = 1`), $P_f(5/3)$ on $b$ (`isInvTriangle_basisFun`, `c₁ = 5/3`), and $|\alpha_{i,j}| = 1 < \frac{16}{15} = \alpha$.
  - At $w = \frac{1}{3} b_0 + \frac{1}{3} b_1 - b_2$ (`witnessVec`), $f(w) = 1$ whereas $\sum_{j=0}^2 |\langle e_j, w \rangle| f(e_j) = \frac{5}{9} + \frac{5}{9} + \frac{7}{9} = \frac{17}{9} > \frac{16}{9} = \alpha c^2 c_1 f(w)$, giving a counterexample to $P_f(\alpha c^2 c_1)$ (`not_isInvTriangle_householderBasis`, `exists_not_isInvTriangle_mul_sq_mul`, `exists_not_isInvTriangle_mul_sq_mul_real`, `exists_not_isInvTriangle_mul_sq_mul_complex`).
- **Formalized statement**:
  - `Papers.arxiv_2303_03210.IsInvTriangle.transfer_of_inner_orthogonality` (`Papers/arxiv_2303_03210/BasisEquivalence.lean`): proves under the hypotheses of the proposition that $(e_1, \dots, e_n)$ satisfies $P_f(\alpha c^2 c_1^2)$ (verified on the counterexample by `isInvTriangle_householderBasis_repaired`).

## Source & Attribution

- **Title**: *Some inequalities for norms in $\mathbb{R}^n$ and $\mathbb{C}^n$*
- **Author(s)**: Stefan Gerdjikov, Nikolai Nikolov
- **Copyright**: Copyright © 2023 Stefan Gerdjikov, Nikolai Nikolov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03210 (`arXiv:2303.03210v1`); *Monatshefte für Mathematik*, DOI: https://doi.org/10.1007/s00605-024-02004-7
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Mathematical Scope

This directory formalizes `arXiv:2303.03210v1` inside `namespace Papers.arxiv_2303_03210`, establishing the sharp dimension-dependent constant $2^n - 1$ for the inverted triangle inequality on greedy $f$-minimal and $f$-maximal orthonormal bases of any norm (or seminorm) $f$ on an $n$-dimensional real or complex inner product space, proving sharpness of $2^n - 1$ in every dimension $n \ge 1$, and establishing quantitative norm equivalence across extremal bases.

All definitions and theorems of Sections 1–6 are formalized over any `RCLike` scalar field `𝕜` (`ℝ` or `ℂ`), together with explicit simultaneous specializations to `EuclideanSpace ℂ (Fin n)` and `EuclideanSpace ℝ (Fin n)` for the lower-bound constructions in Section 4:

- **Section 1 (Introduction)**: Directional boundary distance $d_D(z; v)$ (`directionalDist`), balanced interior core (`balancedCore`) and Minkowski gauge seminorm (`domainSeminorm`) on general convex domains `Convex ℝ D` at `z ∈ interior D`, reciprocity $d_D(z; v) = f(v)^{-1}$ on general convex domains and on open/closed seminorm unit balls, equivalence between $f$-extremal and $d_D$-extremal bases, and the two-sided estimate with sharp factor $2^n - 1$ on line-free and bounded convex domains.
- **Section 2 (Preliminaries)**: Supremum-of-inner-products seminorms (`supInner`, `finsetSupInner`), definiteness criterion $U^\perp = \{0\}$ and orthogonal-projection invariance, Hahn–Banach / Fréchet–Riesz dual representation on complete and finite-dimensional inner product spaces (`\label{basic}` part (1), paired with the incomplete pre-Hilbert counterexample in `DualCounterexample.lean`), and the inner-product lower bound $|\langle u, v_0 \rangle| f(v_0) \le f(u)$ at unit-sphere maximizers on general inner product spaces (`\label{basic}` part (2)).
- **Section 3 (Minimal and Maximal Bases)**: Greedy orthogonal-complement $f$-minimal and $f$-maximal orthonormal bases (`IsMinimalBasis`, `IsMaximalBasis`), recursive characterizations, existence on finite-dimensional spaces, unit-modulus collinearity equivalence (`AreEquivalent`), coordinate triangle upper bounds, and the $(2^n - 1)$ inverted triangle inequalities (`\label{minimal}` and `\label{maximal}`).
- **Section 4 (Lower Bounds)**: Inductive dual-polytope and trigonometric constructions showing that for every $n \ge 1$ and $\varepsilon > 0$, there exist norms on $\mathbb{C}^n$ (and by restriction on $\mathbb{R}^n$) admitting a unique-up-to-equivalence $f$-minimal or $f$-maximal orthonormal basis in $\mathbb{R}^n$ and a nonzero real vector $v \in \mathbb{R}^n$ with $(2^n - 1 - \varepsilon) f(v) < \sum_{i=1}^n |\langle v, e_i \rangle| f(e_i)$.
- **Section 5 (Equivalence of Bases)**: Inverted triangle property $P_f(c)$ (`IsInvTriangle`) and hierarchical suffix property $HP_f(c_1, \dots, c_n)$ (`IsHierInvTriangle`), nondecreasing rearrangements of $f$-maximal bases (`IsIncreasingMaximalBasis`), subspace-intersection comparison bounds, pairwise indexwise and uniform $(2^n - 1)$ norm ratio bounds across extremal bases, and transfer of $P_f$ under pairwise difference orthogonality (with amended constant $\alpha c^2 c_1^2$ and Householder counterexample in `TransferCounterexample.lean`; see `## Formalization Notes`).
- **Section 6 (Open Problems)**: Optimal basis constants $c_n^\perp(V)$, $c_n^\angle(V)$, and $c_n^\alpha(V)$ (`orthogonalConst`, `unitBasisConst`, `angleConst`), attainment (`IsLeast`) via sphere-product compactness, endpoint identities $c_n^\perp(V) = c_n^0(V)$ and $c_n^\angle(V) = c_n^1(V)$, antitonicity in $\alpha$, evaluation to $1$ in dimension $1$, and the universal bounds $1 \le c_n^\angle(V) \le c_n^\alpha(V) \le c_n^\perp(V) \le 2^{\dim V} - 1$ (Section 6's motivational citations to planar literature constants of Lassak (2002) and Asplund (1960) introduce open problems rather than theorems proved in `arXiv:2303.03210v1`).

## Section-to-Module Mapping

All declarations below reside in `namespace Papers.arxiv_2303_03210`:

| Paper section (`main.tex`) | Module | Key Lean declarations |
|:--- |:--- |:--- |
| Section 1 (`\label{eq_basic}`, lines 108–187) | `Papers/arxiv_2303_03210/DirectionalDistance.lean` | `directionalDist`, `balancedCore`, `domainSeminorm`, `directionalDist_eq_inv_domainSeminorm`, `domainSeminorm_eq_zero_imp_iff_no_line`, `directionalDist_bounds_of_directionalDist_ge_of_no_line`, `directionalDist_bounds_of_directionalDist_le_of_no_line`, `directionalDist_bounds_of_directionalDist_ge_of_isBounded`, `directionalDist_bounds_of_directionalDist_le_of_isBounded`, `directionalDist_closedBall_bounds_of_isMinimalBasis`, `directionalDist_closedBall_bounds_of_isMaximalBasis` |
| Section 2 (`\label{sec:preliminaries}`, lines 194–256) | `Papers/arxiv_2303_03210/DualSeminorms.lean`, `Papers/arxiv_2303_03210/DualCounterexample.lean` | `supInner`, `finsetSupInner`, `supInner_eq_zero_imp_iff_orthogonal_eq_bot`, `supInner_starProjection_orthogonal`, `exists_eq_sSup_norm_inner`, `exists_eq_sSup_norm_inner_of_finiteDimensional`, `norm_inner_mul_le_of_isMaxOn_sphere`, `IncompleteCounterexample.not_exists_eq_sSup_norm_inner_counterexampleNorm` |
| Section 3 (`\label{sec:min_max}`, lines 257–346) | `Papers/arxiv_2303_03210/ExtremalBases.lean`, `Papers/arxiv_2303_03210/InvertedTriangle.lean` | `IsMinimalBasis`, `IsMaximalBasis`, `exists_isMinimalBasis`, `exists_isMaximalBasis`, `AreEquivalent`, `seminorm_le_sum_norm_inner_mul`, `IsMinimalBasis.sum_norm_inner_mul_le`, `IsMaximalBasis.sum_norm_inner_mul_le` |
| Section 4 (`\label{sec:lower_bounds}`, lines 347–556) | `Papers/arxiv_2303_03210/MinimalSharpness.lean`, `Papers/arxiv_2303_03210/MaximalSharpness.lean` | `ofRealLinearIsometry`, `exists_isMinimalBasis_unique_lt`, `exists_isMinimalBasis_unique_le`, `exists_isMinimalBasis_complex_lt`, `exists_isMinimalBasis_complex_le`, `exists_isMaximalBasis_unique_lt`, `exists_isMaximalBasis_complex_lt` |
| Section 5 (`\label{sec:comparison}`, lines 558–691) | `Papers/arxiv_2303_03210/BasisEquivalence.lean`, `Papers/arxiv_2303_03210/TransferCounterexample.lean` | `IsInvTriangle`, `IsHierInvTriangle`, `IsIncreasingMaximalBasis`, `IsMinimalBasis.apply_le_sqrt_mul_of_monotone`, `IsHierInvTriangle.apply_le_mul_sqrt_mul_of_monotone`, `IsMinimalBasis.div_bounds_of_isMinimalBasis`, `IsMinimalBasis.div_bounds_of_isIncreasingMaximalBasis`, `IsIncreasingMaximalBasis.div_bounds_of_isIncreasingMaximalBasis`, `IsInvTriangle.transfer_of_inner_orthogonality`, `TransferCounterexample.exists_not_isInvTriangle_mul_sq_mul` |
| Section 6 (`\label{sec:open}`, lines 693–727) | `Papers/arxiv_2303_03210/ExtremalConstants.lean` | `orthogonalConst`, `unitBasisConst`, `angleConst`, `orthogonalConst_eq_angleConst_zero`, `unitBasisConst_eq_angleConst_one`, `isLeast_angleConst`, `angleConst_antitoneOn`, `orthogonalConst_le_two_pow_sub_one`, `angleConst_eq_one_of_finrank_eq_one` |

## Notes on Conventions

- **Inner-product linearity convention**: `main.tex` takes $\langle \cdot, \cdot \rangle$ to be linear in the first argument and conjugate-linear in the second, whereas Mathlib's `⟪·, ·⟫_𝕜` is conjugate-linear in the first argument and linear in the second. Because `‖⟪x, y⟫_𝕜‖ = ‖⟪y, x⟫_𝕜‖` and `⟪x, y⟫_𝕜 = 0 ↔ ⟪y, x⟫_𝕜 = 0`, all norm and orthogonality formulas agree directly, and `InvertedTriangle.lean` exports both argument orders.
- **Increasing-order convention in Section 5**: In Section 3, an $f$-maximal basis $(d_1, \dots, d_n)$ satisfies $f(d_1) \ge \dots \ge f(d_n)$, whereas Section 5 arranges bases in nondecreasing order $f(e_1) \le \dots \le f(e_n)$. `IsIncreasingMaximalBasis` models this nondecreasing rearrangement (`IsIncreasingMaximalBasis e f ↔ IsMaximalBasis (e.reindex Fin.revPerm) f`), and `BasisEquivalence.lean` provides Corollary 10 both for `IsIncreasingMaximalBasis` and directly for `IsMaximalBasis` via `Fin.rev`.
- **Formalization notes**: Two statement discrepancies (completeness in `Lemma 1(1)` and the factor $c_1^2$ in the Section 5 transfer proposition) are documented with counterexamples and amended theorems in `## Formalization Notes`.
