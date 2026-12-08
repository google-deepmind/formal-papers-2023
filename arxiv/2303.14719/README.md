# `arxiv-2303.14719`: Dense forests constructed from grids

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`; zero megatheorems and zero open-conjecture hypotheses) of Victor Shirandami, *Dense forests constructed from grids* (`arXiv:2303.14719v2`, published in *Mathematische Zeitschrift*).

## Formalization Notes

The notes below record four statement discrepancies encountered while formalizing Victor Shirandami, *Dense forests constructed from grids* (`arXiv:2303.14719v2`, `main.tex`). Each entry cites the exact compiled location in `arXiv:2303.14719v2`, explains the mathematical discrepancy, points to a compiling Lean 4 counterexample on genuine carriers satisfying all remaining hypotheses, and points to the sharp amended theorem(s). All paper declarations below are in `namespace Papers.arxiv_2303_14719`.

---

### 1. Non-zero hypothesis `vᵢ ≠ 0` in Theorem 1.1(1)

1. **Source location**: `main.tex` (`arXiv:2303.14719v2`), lines 109–122 (Theorem 1.1), item (1):
   > "There do not exist vectors $\mathbf{v}_1, \dots, \mathbf{v}_k \in \mathbb{R}^n$ each with rationally dependent components such that $M_1 \mathbf{v}_1 = \dots = M_k \mathbf{v}_k$."
2. **Explanation**: The zero vector $\mathbf{0} \in \mathbb{R}^n$ has rationally dependent components and satisfies $M_1 \mathbf{0} = \dots = M_k \mathbf{0} = \mathbf{0}$ for every tuple $(M_1, \dots, M_k) \in \mathrm{GL}_n(\mathbb{R})^k$. Consequently, item (1) as literally written never holds, whereas item (2) holds for generic pairs of matrices — in particular for $n = 2, k = 2$, $M_1 = I_2$, and $M_2 = \begin{pmatrix} 1 & \sqrt{2} \\ \sqrt{3} & 2 \end{pmatrix}$, since $\{1, \sqrt{2}, \sqrt{3}\}$ is $\mathbb{Q}$-linearly independent. In Section 2 (lines 242–246), the proof normalizes onto $\mathbb{S}^{n-1}$ by dividing by $\|M_1 \mathbf{v}_1\|_2$, which requires $M_1 \mathbf{v}_1 \neq \mathbf{0}$ (equivalently $\mathbf{v}_i \neq \mathbf{0}$ for all $i$).
3. **Compiling Lean counterexample**: `gridsTheorem_literal_item1_counterexample` in `Papers/arxiv_2303_14719/DenseForest.lean`.
4. **Amended theorems**: `tfae_isDenseForest_gridUnion` (for all $n \ge 2, k \ge 1$) and `isDenseForest_gridUnion_iff` (for all $n \ge 2, k \ge 2$) in `Papers/arxiv_2303_14719/DenseForest.lean`, adding `∀ i, v i ≠ 0`.

---

### 2. Half-period endpoint shift in Lemma 3.1

1. **Source location**: `main.tex` (`arXiv:2303.14719v2`), lines 313–324 (Lemma 3.1):
   > "Let $\delta > 0$, $S \in \mathbb{N}$, and let $\mathbf{u} \in \mathbb{S}^d$ such that $\|\mathbf{u}\|_\infty = |u_{d+1}|$. If $\Sigma_S(\mathbf{u})$ is $\delta$-dense in $[0,1)^d$, then $\Delta_{\sqrt{d+1} S}(\mathbf{u})$ is $\delta$-dense in $[0,1)^{d+1}$."
2. **Explanation**: In the proof (line 321), shifting from slice $F_0$ to an interior slice $F_\sigma$ ($\sigma \in (0, 1)$) misses one endpoint segment unless $T$ is enlarged by $|u_{d+1}|^{-1}/2$ to accommodate a centered shift $\tilde{\sigma} \in [-1/2, 1/2]$. Explicitly, for $d = 1$, $S = 1$, $\delta = \frac{19}{100}$, and $\mathbf{u} = (\frac{2}{\sqrt{13}}, \frac{3}{\sqrt{13}}) \in \mathbb{S}^1$ (with $\|\mathbf{u}\|_\infty = |u_2| = \frac{3}{\sqrt{13}}$):
   - $\Sigma_1(\mathbf{u}) = \{0, \frac{1}{3}, \frac{2}{3}\} \bmod 1$ has covering radius $\frac{1}{6} < \frac{19}{100}$, so $\Sigma_1(\mathbf{u})$ is $\delta$-dense in $[0,1)$.
   - For the target $\mathbf{x} = (0, \frac{1}{2}) \in [0, 1)^2$, every $t \in [-\sqrt{2}, \sqrt{2}]$ satisfies $\|t \mathbf{u} - \mathbf{x}\|_{\mathbb{T}^2,\infty} \ge \frac{1}{5} > \frac{19}{100}$ (across all three candidate integer rounds of $t u_2 - \frac{1}{2}$, since $|t u_2| \le \frac{3\sqrt{2}}{\sqrt{13}} < \frac{3}{2}$). Thus $\Delta_{\sqrt{2} \cdot 1}(\mathbf{u})$ is not $\delta$-dense (under either strict `< δ` or non-strict `≤ δ` density).
3. **Compiling Lean counterexample**: `lft2_literal_counterexample` in `Papers/arxiv_2303_14719/TorusLinearFlow.lean`.
4. **Amended theorems & downstream preservation**:
   - `isTorusDeltaDense_linearFlowSet_of_discreteFlowSet_div` and `isTorusDeltaDense_linearFlowSet_of_discreteFlowSet` in `Papers/arxiv_2303_14719/TorusLinearFlow.lean` establish the sharp bound $\Delta_{\sqrt{d+1}(S + 1/2)}(\mathbf{u})$ (replacing $S$ by $S + 1/2$).
   - Crucially, **Lemma 3.3 and Proposition 1.4 hold with their exact unmodified bounds $\sqrt{d+1}\,S$** (`isTorusDeltaDense_linearFlowSet_of_diophantine` and `exists_int_vec_of_not_isTorusDeltaDense_linearFlowSet`), because strict Cassels transference (`Matrix.exists_int_distToInt_sub_lt_of_homogeneous_ge`) yields integer multipliers with $|m| < S$, hence $|m| \le S - 1$, and $(S - 1) + \frac{1}{2} \le S$.

---

### 3. Monotonicity direction and reverse doubling in Proposition 4.2

1. **Source location**: `main.tex` (`arXiv:2303.14719v2`), lines 467–482 (Proposition 4.2):
   > "Let $f: \mathbb{R}_{>0} \to \mathbb{R}_{>0}$ be a monotonic increasing function such that $f(2\varepsilon)/f(\varepsilon) \ll 1$ as $\varepsilon \to 0^+$."
2. **Explanation**: Visibility envelopes $V(\varepsilon)$ grow as $\varepsilon \to 0^+$: in the proof of Theorem 1.2 (line 577), the specialization $f(\varepsilon) = \varepsilon^{-d-\lambda}$ is *decreasing* on $(0, \infty)$ and satisfies the *reverse* doubling bound $f(\varepsilon/2)/f(\varepsilon) = 2^{d+\lambda} \ll 1$ (whereas $f(2\varepsilon)/f(\varepsilon) \le 1$ is automatic for any decreasing positive function). Under the literal hypotheses ("monotonic increasing" and $f(2\varepsilon)/f(\varepsilon) \ll 1$), taking $d = 2$, any $k \ge 1$ (in particular $k = 5 > d^2$), $M_i = I_3$, $R_i = I_3$, $\mathbf{g}_i = \mathbf{0}$, and $f(\varepsilon) = \varepsilon^{10}$ satisfies `StrictMonoOn f (Set.Ioi 0)` and $f(2\varepsilon)/f(\varepsilon) = 2^{10}$, while $F = \mathbb{Z}^3$ is not a dense forest (hence admits no visibility function $V(\varepsilon) \ll f(\varepsilon)$). Yet $2^l f(2^{-l})^{1 - 1/2} = 2^{-4l} \to 0$, so for every constant $C > 0$, the inequality $\|\mathbf{q}_i\|_\infty \le C \cdot 2^{-4l}$ has no nonzero integer solutions $\mathbf{q}_i \in \mathbb{Z}^3 \setminus \{\mathbf{0}\}$ for sufficiently large $l$.
3. **Compiling Lean counterexample**: `complicatedProp_literal_monotone_counterexample` in `Papers/arxiv_2303_14719/MetricalObstruction.lean` (valid for all $k \ge 1$).
4. **Amended theorems**: `complicated_proposition_uniform` and `complicated_proposition` in `Papers/arxiv_2303_14719/MetricalObstruction.lean`, using `AntitoneOn f (Set.Ioi 0)` and reverse doubling `∃ C_f > 0, ∃ ε₀ > 0, ∀ ε ∈ Ioo 0 ε₀, f (ε / 2) ≤ C_f * f ε` (which hold for $f(\varepsilon) = \varepsilon^{-d-\lambda}$ in Theorem 1.2 without requiring $f(\varepsilon) \to +\infty$).

---

### 4. Right-multiplication shear alignment in Theorem 1.3

1. **Source location**: `main.tex` (`arXiv:2303.14719v2`), lines 149–178 (Equation (1.2) and Theorem 1.3):
   > "Assume $k > d^2$. Given $M_1, \dots, M_k \in \mathrm{GL}_{d+1}(\mathbb{R})$ and $\delta > 0$, for $\lambda_k$-almost all $(\mathbf{x}_1, \dots, \mathbf{x}_k) \in \mathbb{R}^{d \times k}$, and all $\mathbf{g}_1, \dots, \mathbf{g}_k \in \mathbb{R}^{d+1}$, the set $\bigcup_{j=1}^{d+1} Y_j F$ (where $Y_j \mathbf{e}_{d+1} = \mathbf{e}_j$) with $F = \bigcup_{i=1}^k (M_i T(\mathbf{x}_i) \cdot \mathbb{Z}^{d+1} + \mathbf{g}_i)$ is a dense forest admitting a visibility function $V(\varepsilon) \ll_{d,\delta} \varepsilon^{-d-\sigma_d(k)-\delta}$."
2. **Explanation**: Right-multiplying by the upper-triangular shear $T(\mathbf{x})$ fixes the hyperplane $H_0 := \mathbb{R}^d \times \{0\}$ pointwise: $(M_i T(\mathbf{x}_i))^{-1} \mathbf{v} = T(-\mathbf{x}_i) M_i^{-1} \mathbf{v} = M_i^{-1} \mathbf{v}$ whenever $(M_i^{-1} \mathbf{v})_{d+1} = 0$. Consequently, the directions unaffected by $T(\mathbf{x}_i)$ are the transformed hyperplanes $Y_j M_i H_0$ rather than $Y_j H_0$. For general $M_i \in \mathrm{GL}_{d+1}(\mathbb{R})$ when $d \ge 2$, the intersection $\bigcap_{j=1}^{d+1} Y_j M_i H_0$ can contain a nonzero direction $\mathbf{w}$:
   - **Concrete counterexample ($d = 2, n = 3$, any $k$)**: With cyclic rotations $Y_0, Y_1, Y_2 \in \mathrm{SO}(3)$ satisfying $Y_j \mathbf{e}_3 = \mathbf{e}_{j+1}$ ($Y_2 = I_3$, $Y_0(x,y,z) = (z,x,y)$, $Y_1(x,y,z) = (y,z,x)$) and $M_i = M := \begin{pmatrix} 1 & 0 & 0 \\ 1 & 1 & 0 \\ 1 & 0 & 1 \end{pmatrix} \in \mathrm{GL}_3(\mathbb{R})$, the vector $\mathbf{w} = (1, 1, 1)$ is fixed by every $Y_j$, and $(Y_j M T(\mathbf{x}_i))^{-1} \mathbf{w} = T(-\mathbf{x}_i) M^{-1} \mathbf{w} = T(-\mathbf{x}_i) \mathbf{e}_1 = \mathbf{e}_1 = (1, 0, 0)$ has rationally dependent components for every $\mathbf{x}_i \in \mathbb{R}^2$, every $j$, and every $i$. By Theorem 1.1 (`tfae_isDenseForest_gridUnion`), $\bigcup_j Y_j F$ is not a dense forest for *any* $(\mathbf{x}_1, \dots, \mathbf{x}_k)$ and *any* $(\mathbf{g}_1, \dots, \mathbf{g}_k)$ (so the conclusion fails on a set of full Lebesgue measure).
   - **Universal $d = 2$ obstruction**: For *every* choice of $Y_0, Y_1, Y_2 \in \mathrm{SO}(3)$ and every $k \in \mathbb{N}$, the odd continuous map $\mathbf{w} \mapsto \det[Y_0^{-1} \mathbf{w}, Y_1^{-1} \mathbf{w}, Y_2^{-1} \mathbf{w}]$ vanishes at some $\mathbf{w} \in \mathbb{S}^2$, so $\{Y_0^{-1} \mathbf{w}, Y_1^{-1} \mathbf{w}, Y_2^{-1} \mathbf{w}\}$ lies in a plane $M H_0$ for some $M \in \mathrm{GL}_3(\mathbb{R})$.
3. **Compiling Lean counterexamples**: `metricalTheorem'_literal_counterexample` and `metricalTheorem'_forall_rotations_counterexample` in `Papers/arxiv_2303_14719/UnipotentShear.lean`.
4. **Amended theorems & unconditional special cases** (`Papers/arxiv_2303_14719/UnipotentMetrical.lean`):
   - **Repair A (per-grid hyperplane avoidance for right shears)**: `metrical_theorem'_right_shear` and `metrical_theorem'_right_shear_isBigO` establish the right-shear bound $M_i T(\mathbf{x}_i)$ under $\bigcap_{j=1}^{d+1} Y_j M_i (\mathbb{R}^d \times \{0\}) = \{\mathbf{0}\}$ for all $i$.
   - **Unconditional right-shear cases**:
     - `metrical_theorem'_dim_one`: holds unconditionally for all $M_i \in \mathrm{GL}_2(\mathbb{R})$ in dimension $n = 2$ ($d = 1$).
     - `metrical_theorem'_upper_triangular`: holds unconditionally in all dimensions $d \ge 1$ whenever each $M_i$ preserves $\mathbb{R}^d \times \{0\}$ (including diagonal and upper-triangular matrices).
   - **Repair B (unconditional left shears)**: `metrical_theorem'_left_shear` and `metrical_theorem'_left_shear_isBigO` establish the bound unconditionally for arbitrary $M_1, \dots, M_k \in \mathrm{GL}_{d+1}(\mathbb{R})$ and any $Y_1, \dots, Y_{d+1} \in \mathrm{SO}(d+1)$ with $Y_j \mathbf{e}_{d+1} = \mathbf{e}_j$ when shearing on the left via $T(\mathbf{x}_i) M_i$ (matching the discussion on line 177 of $\mathcal{T}$ acting directly on the $(d+1)$-th coordinate axis).

## Source & Attribution

- **Title**: *Dense forests constructed from grids*
- **Author(s)**: Victor Shirandami
- **Copyright**: Copyright © 2023 Victor Shirandami (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14719 (`arXiv:2303.14719v2`); DOI: https://doi.org/10.1007/s00209-023-03331-5; *Mathematische Zeitschrift*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint (`arXiv:2303.14719v2`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Module Layout

### Shared `PaperLib` Prerequisites
- `PaperLib/NumberTheory/DiophantineApproximation/InhomogeneousTransference.lean`:
  Macbeath's sumset theorem on compact tori `(ι → AddCircle (1 : ℝ))` via Kneser's theorem (`Finset.kneser_add`), Cassels' inhomogeneous transference theorem (1957, Ch. V, Theorem VI) in both strict and non-strict forms, and strict-bound simultaneous Dirichlet approximation.
- `PaperLib/Geometry/Sphere/BiSphericalCap.lean`:
  Projective sine distance `Projectivization.sineDist`, projective Lipschitz constant `Projectivization.projLipschitzConst`, bi-spherical caps `Metric.biSphericalCap` with optimal $O_d(\eta^{-d})$ finite covers via cube-face radial projection, pushforward of $\mathrm{SO}(d+1)$ Haar probability measure onto `TauCeti.Probability.uniformSphereMeasure`, and the constant-1 bi-spherical cap measure bound $\eta^d$.

### Paper Formalization (`Papers/arxiv_2303_14719/`, `namespace Papers.arxiv_2303_14719`)
| Module | Scope | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_14719/DenseForest.lean` | Introduction, Problem 1.1, Theorem 1.1, Section 2 | `IsDenseForest`, `IsVisibilityFunction`, `HasFiniteDensity`, `hasFiniteDensity_of_isUniformlyDiscrete`, `directionalVisibility`, `GridSpace`, `tfae_hasDirectionalVisibility_gridUnion`, `tfae_isDenseForest_gridUnion`, `isDenseForest_gridUnion_iff`, `gridsTheorem_literal_item1_counterexample`, `not_isDenseForest_single_honeycomb`, `exists_two_rotations_honeycomb_isDenseForest` |
| `Papers/arxiv_2303_14719/TorusLinearFlow.lean` | Proposition 1.4, Section 3 | `torusSupNorm`, `IsTorusDeltaDense`, `linearFlowSet`, `discreteFlowSet`, `lft2_literal_counterexample`, `isTorusDeltaDense_linearFlowSet_of_discreteFlowSet`, `cassels_transference_paper`, `isTorusDeltaDense_linearFlowSet_of_diophantine`, `exists_int_vec_of_not_isTorusDeltaDense_linearFlowSet` |
| `Papers/arxiv_2303_14719/MetricalObstruction.lean` | Section 4 (Lemma 4.1, Proposition 4.2) | `rotMulGL`, `exists_biSphericalCap_cover_le`, `complicatedProp_literal_monotone_counterexample`, `complicated_proposition_uniform`, `complicated_proposition` |
| `Papers/arxiv_2303_14719/MetricalTheory.lean` | Theorem 1.2, Section 4 | `badRotationSet`, `measure_badRotationSet_le`, `sum_inv_norm_pow_le`, `sigmaD`, `metrical_theorem`, `metrical_theorem_isBigO` |
| `Papers/arxiv_2303_14719/UnipotentShear.lean` | Eq. (1.2), unipotent shears $T(\mathbf{x})$, Note 4 counterexamples, unipotent projective-distance measure bound | `unipotentShearMat`, `unipotentShearGL`, `rotatedSetUnion`, `metricalTheorem'_literal_counterexample`, `metricalTheorem'_forall_rotations_counterexample`, `volume_unipotentShear_sineDist_lt_le` |
| `Papers/arxiv_2303_14719/UnipotentMetrical.lean` | Theorem 1.3 repairs and corollaries | `metrical_theorem'_right_shear`, `metrical_theorem'_right_shear_isBigO`, `metrical_theorem'_dim_one`, `metrical_theorem'_upper_triangular`, `metrical_theorem'_left_shear`, `metrical_theorem'_left_shear_isBigO`, `exists_specialOrthogonal_mulVec_last_eq` |
| `Papers/arxiv_2303_14719/` | Paper umbrella | Re-exports all six paper modules |

## Source Correspondence

| Paper Item (`arXiv:2303.14719v2`, `main.tex`) | Lean Declaration(s) (`Papers.arxiv_2303_14719`) | Status |
|:--- |:--- |:--- |
| Problem 1.1 (lines 92–98, 124) | `not_isDenseForest_single_honeycomb`, `exists_two_rotations_honeycomb_isDenseForest` | Faithful ($k = 2$ optimal) |
| Theorem 1.1 (lines 109–122) | `tfae_isDenseForest_gridUnion`, `isDenseForest_gridUnion_iff`, `gridsTheorem_literal_item1_counterexample` | Repaired (Note 1: `v i ≠ 0`) |
| Theorem 1.2 (lines 130–143, 553–595) | `metrical_theorem`, `metrical_theorem_isBigO` | Faithful |
| Theorem 1.3 (lines 149–178) | `metricalTheorem'_literal_counterexample`, `metricalTheorem'_forall_rotations_counterexample`, `metrical_theorem'_right_shear`, `metrical_theorem'_right_shear_isBigO`, `metrical_theorem'_dim_one`, `metrical_theorem'_upper_triangular`, `metrical_theorem'_left_shear`, `metrical_theorem'_left_shear_isBigO` | Repaired (Note 4: right-shear hyperplane avoidance & unconditional left-shear) |
| Proposition 1.4 (lines 187–197, 388–449) | `exists_int_vec_of_not_isTorusDeltaDense_linearFlowSet` | Faithful (unmodified bound) |
| Lemma 2.1 (lines 265–276) | `tfae_hasDirectionalVisibility_gridUnion` | Faithful |
| Lemma 3.1 (lines 313–324) | `lft2_literal_counterexample`, `isTorusDeltaDense_linearFlowSet_of_discreteFlowSet` | Repaired (Note 2: $S + 1/2$) |
| Proposition 3.2 (lines 326–343) | `cassels_transference_paper`, `Matrix.exists_int_distToInt_sub_le_of_homogeneous_ge` | Faithful (generalized in `PaperLib`) |
| Lemma 3.3 (lines 345–386) | `isTorusDeltaDense_linearFlowSet_of_diophantine` | Faithful (unmodified bound) |
| Lemma 4.1 (lines 456–461) | `exists_biSphericalCap_cover_le`, `Metric.exists_finset_biSphericalCap_cover` | Faithful (explicit constant) |
| Proposition 4.2 (lines 467–511) | `complicatedProp_literal_monotone_counterexample`, `complicated_proposition_uniform`, `complicated_proposition` | Repaired (Note 3: antitone + reverse doubling) |
| Lemma 4.3 (lines 518–552) | `measure_badRotationSet_le`, `Matrix.SpecialOrthogonalGroup.haarProbMeasure_sineDist_actSphere_lt_le` | Faithful (explicit constant $1$) |

## Verification

- **Axioms**: Proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`; zero `sorry`, zero custom axioms, zero megatheorems).
