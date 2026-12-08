# Formalization of *The Generalised (Uniform) Mazur Intersection Property* (`arXiv:2301.01974v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of every compiled definition, lemma, theorem, corollary, remark, implication diagram, and separating Banach-space counterexample in Pradipta Bandyopadhyay and Deepak Gothwal, *"The generalised (uniform) Mazur Intersection Property"* (`arXiv:2301.01974v1`).

All declarations in `Papers/arxiv_2301_01974/` and `Papers/arxiv_2301_01974/*.lean` live inside `namespace Papers.arxiv_2301_01974` and are verified purely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external megatheorems and zero unproved conjecture or preprint hypotheses.

## Formalization Notes

- **Paper**: Pradipta Bandyopadhyay and Deepak Gothwal, *"The generalised (uniform) Mazur Intersection Property"*, `arXiv:2301.01974v1` (https://arxiv.org/abs/2301.01974; DOI: https://doi.org/10.1016/j.jmaa.2023.127001).
- **Compiled source**: `main.tex`.

The following two discrepancies in the compiled source of `arXiv:2301.01974v1` were identified during formalization, accompanied by compiling counterexamples on genuine real Banach spaces satisfying all standing assumptions and by amended theorems proved under standard Lean axioms.

---

### 1. Section 2, Definition 2.3(d) (`main.tex`, lines 186 vs. 188)

#### Source statement

For $\varepsilon, \delta > 0$ and $C \in \mathcal{C}$ in a real Banach space $X$, line 186 of `main.tex` (`arXiv:2301.01974v1`, citing Bandyopadhyay, *Colloq. Math.* 63 (1992), 45–56) writes

$$
M_{\varepsilon, \delta, C}(X)
  = \left\{x \in S(X) :
      \sup_{0 < \lVert y \rVert < \delta,\; y \in C}
        \frac{\lVert x + y \rVert + \lVert x - y \rVert - 2}{\lVert y \rVert}
      < \varepsilon\right\},
$$

and line 188 immediately adds:

> *"In other words, $M_{\varepsilon, \delta, C}(X) = \{x \in S(X) : d_1(C, x, \delta) < \varepsilon\}$."*

where Definition 2.3(c) (line 180) defines

$$
d_1(C, x, \delta)
  = \sup_{0 < \lambda < \delta,\; y \in C}
      \frac{\lVert x + \lambda y \rVert + \lVert x - \lambda y \rVert - 2}{\lambda}.
$$

#### Discrepancy and counterexample

For $C = B[0, 1]$ and $0 < \delta \le 1$, every $z \in B[0, 1]$ with $0 < \lVert z \rVert < \delta$ writes as $z = \lambda u$ with $\lambda = \lVert z \rVert \in (0, \delta)$ and $u = z / \lVert z \rVert \in B[0, 1]$, so the two expressions coincide (`Papers.arxiv_2301_01974.smoothSphereDelta_closedBall_eq_unscaled_of_le_one`). For a general member $C$ of a compatible class $\mathcal{C}$, however, $C$ need not intersect $\{y \in X : 0 < \lVert y \rVert < \delta\}$ even when $C$ contains nonzero vectors:

- Take the real Banach space $X = \ell^1(\mathbb{N})$ (`lp (fun _ : ℕ ↦ ℝ) 1`), the compatible class $\mathcal{C} = \mathcal{B}$ (`boundedSubsets X`), the singleton $C = \{e_1\} \in \mathcal{B}$, the unit vector $x = e_0 \in S(X)$, $\delta = 1/2$, and $\varepsilon = 1$.
- Because $\lVert e_1 \rVert = 1 \ge 1/2$, the index set $\{y \in C : 0 < \lVert y \rVert < 1/2\}$ is empty, so the unscaled supremum on line 186 vanishes ($0 < 1$) and includes $e_0$.
- By contrast, for every $\lambda \in (0, 1/2)$,
  $$
  \frac{\lVert e_0 + \lambda e_1 \rVert_1 + \lVert e_0 - \lambda e_1 \rVert_1 - 2}{\lambda}
    = \frac{(1 + \lambda) + (1 + \lambda) - 2}{\lambda}
    = 2,
  $$
  so $d_1(C, e_0, 1/2) = 2 \ge 1$ and $e_0 \notin \{z \in S(X) : d_1(C, z, 1/2) < 1\}$.

This counterexample is verified in `Papers/arxiv_2301_01974/SummaryDiagrams.lean` as `Papers.arxiv_2301_01974.not_smoothSphereDelta_eq_unscaled_lp_one`.

#### Resolution

Every proof in `arXiv:2301.01974v1` that uses $M_{\varepsilon, \delta, C}(X)$ (Lemma 3.4 `(a) → (b)` on line 272, Lemma 3.4 `(d) → (a)` on line 351, and Theorem 4.2 `(f)` on line 456) invokes the characterization $d_1(C, x, \delta) < \varepsilon$ from line 188. Accordingly, `Papers.arxiv_2301_01974.smoothSphereDelta` is defined by $\{x \in S(X) : d_1(C, x, \delta) < \varepsilon\}$, and `smoothSphereDelta_closedBall_eq_unscaled_of_le_one` records its agreement with line 186 on $C = B[0, 1]$ for $\delta \le 1$.

---

### 2. Section 2, Lemma 2.4(iii) (, `main.tex`, line 204)

#### Source statement

Lemma 2.4 (, lines 199–206 of `main.tex` in `arXiv:2301.01974v1`, adapting Lemma 2.10 of Bandyopadhyay–Ganesh–Gothwal, *Studia Math.* 260 (2021), 273–283, where $C = B(X)$ is the closed unit ball) states that for any $\alpha, \delta > 0$, $x \in S(X)$, and $C \in \mathcal{C}$:

> *(iii) $d_1(C, x, \delta) \le d_3(C, x, 2\delta)$.*

#### Discrepancy and counterexamples

The left-hand side $d_1(C, x, \delta)$ scales $y \in C$ by $\lambda \in (0, \delta)$, so replacing $C$ by $t C$ ($t > 0$) satisfies $d_1(t C, x, \delta) = t \, d_1(C, x, t\delta)$, whereas $d_3(t C, x, 2\delta) = t \, d_3(C, x, 2\delta)$ because the sphere neighborhood $S(X) \cap B(x, 2\delta)$ in $d_3$ does not scale with the norm bound of $C$. Specifically, in any nontrivial real Banach space $X$, fix $x \in S(X)$, the compatible class $\mathcal{C} = \mathcal{B}$, $C = \{10 x\} \in \mathcal{B}$, and $\delta = 1/4$:

- Every $f, g \in S(B(X^*), x, 1/2)$ satisfies $1/2 < f(x) \le 1$ and $1/2 < g(x) \le 1$, so $\lvert f(10 x) - g(10 x) \rvert = 10 \lvert f(x) - g(x) \rvert \le 5$, giving $d_3(C, x, 2\delta) \le d_2(C, x, 1/2) \le 5$.
- Meanwhile, taking $\lambda = 1/5 \in (0, 1/4)$ and $y = 10 x \in C$ gives $x - \lambda y = -x$, where $(x + \lambda y)$ and $(x - \lambda y)$ point in opposite directions:
  $$
  \frac{\lVert x + (1/5)(10 x) \rVert + \lVert x - (1/5)(10 x) \rVert - 2}{1/5}
    = \frac{\lVert 3 x \rVert + \lVert -x \rVert - 2}{1/5}
    = \frac{3 + 1 - 2}{1/5}
    = 10 > 5 \ge d_3(C, x, 2\delta).
  $$

This counterexample is verified in `Papers/arxiv_2301_01974/Moduli.lean` both on $X = \mathbb{R}$ (`Papers.arxiv_2301_01974.not_forall_sliceModulus1_le_sliceModulus3_real`) and on the infinite-dimensional Hilbert space $X = \ell^2(\mathbb{N})$ (`Papers.arxiv_2301_01974.not_forall_sliceModulus1_le_sliceModulus3_lp_two`).

#### Formalization

In `Papers/arxiv_2301_01974/Moduli.lean`, we prove the sharp norm-bounded inequality:

- `Papers.arxiv_2301_01974.sliceModulus1_le_sliceModulus3_of_norm_le`: if $x \in S(X)$, $\delta > 0$, $R \ge 0$, and $\forall y \in C,\; \lVert y \rVert \le R$, then
  $$
  d_1(C, x, \delta) \le d_3(C, x, 2 R \delta).
  $$
- `Papers.arxiv_2301_01974.sliceModulus1_le_sliceModulus3`: when $C \subseteq B[0, 1]$ ($R = 1$), the literal inequality
  $$
  d_1(C, x, \delta) \le d_3(C, x, 2\delta)
  $$
  holds verbatim.

All downstream results in the paper hold without any extra hypotheses: in Theorem 4.2 `(e) → (f)` (`main.tex` line 456), $C \subseteq B(X)$ already satisfies $R = 1$, while in Lemma 3.4 `(d) → (a)` (`main.tex` line 351), choosing a positive norm bound $R > 0$ for the bounded set $C_0 \in \mathcal{C}$ and setting $\delta' = \delta / (2 R)$ yields $d_1(C_0, x, \delta') \le d_3(C_0, x, \delta)$.

## Source & Attribution

- **Title**: *The generalised (uniform) Mazur Intersection Property*
- **Author(s)**: Pradipta Bandyopadhyay, Deepak Gothwal
- **Copyright**: Copyright © 2023 Pradipta Bandyopadhyay, Deepak Gothwal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.01974 (`arXiv:2301.01974v1`, version `arXiv:2301.01974v1`); DOI: https://doi.org/10.1016/j.jmaa.2023.127001; *Journal of Mathematical Analysis and Applications*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `PaperLib/Analysis/NormedSpace/WeakCompactHull.lean` | Paper-independent Krein–Šmulian weak compactness of `closedConvexHull ℝ s` and `closedAbsConvexHull ℝ s` in real Banach spaces (`NormedSpace.isCompact_toWeakSpace_closedConvexHull`, `NormedSpace.isCompact_toWeakSpace_closedAbsConvexHull`). |
| `Papers/arxiv_2301_01974/Defs.lean` | Core definitions and `@[simp]` APIs: `coneGen`, `IsCompatibleClass`, `dualSetSeminorm`, `dualSetBall`, `dualSetDiam`, `compatTopology`, `IsBallInter`, `HasCMIP`, `HasStrongCMIP`, `unitDualSet`, `IsSupportMapping`, `weakStarSlice`, `IsWeakStarSlice`, `sliceModulus1`/`2`/`3`, `smoothSphereDelta`, `smoothSphere`, `asympSupportSet`, `IsWeakStarDentingPoint`, `IsWeakStarSemidentingPoint`, `IsCDentingPoint`, `IsCSemidentingPoint`, `IsStrongCSemidentingPoint`, `IsNormTauQuasicontinuous`, `IsCSmoothNorm`, `HasStrongCUMIP`, and `HasCUMIP`. |
| `Papers/arxiv_2301_01974/Moduli.lean` | Section 2 Lemma 2.4 (`sliceModulus2_le_sliceModulus1_add`, `sliceModulus3_le_sliceModulus2`, `sliceModulus1_le_sliceModulus3_of_norm_le`, `sliceModulus1_le_sliceModulus3`, and scaling counterexamples on $\mathbb{R}$ and $\ell^2(\mathbb{N})$) and Section 4 Lemma 4.1 (`subset_closedBall_smul_of_weakStarSlice_pos`). |
| `Papers/arxiv_2301_01974/CompatibleClasses.lean` | Canonical compatible classes `boundedSubsets` ($\mathcal{B}$), `weakCompactSubsets` ($\mathcal{W}$), `compactSubsets` ($\mathcal{K}$), and `finiteDimSubsets` ($\mathcal{F}$), comparisons of $\tau_{\mathcal{B}}$, $\tau_{\mathcal{W}}$, $\tau_{\mathcal{K}}$, and $\tau_{\mathcal{F}}$, and Choquet's weak$^*$-slice lemma for extreme points of $B(X^*)$. |
| `Papers/arxiv_2301_01974/StrongCMIP.lean` | Phelps's seminorm parallel-hyperplane lemma, Section 3 Lemma 3.4 (`isStrongCSemidentingPoint_tfae`), Theorem 3.5 (`hasStrongCMIP_tfae`), Remark 3.6 (`forall_isStrongCSemidentingPoint_iff_dense_exists_weakStarSlice_diam_le`, `forall_isStrongCSemidentingPoint_iff_dense_isCDentingPoint`), and Section 2 Theorem 2.6 `(d) ↔ (e)` (`hasCMIP_iff_forall_isCSemidentingPoint`). |
| `Papers/arxiv_2301_01974/ConeDensity.lean` | Section 2 Theorem 2.6 (`hasCMIP_tfae_of_dense_isCDentingPoint_support` and individual implications), Remark 2.7 (`hasCMIP_iff_dense_coneGen_isCDentingPoint_of_forall_weakStarSlice`), Section 3 Condition $(a')$ (`hasCMIP_iff_dense_coneGen_isStrongCSemidentingPoint`), Corollary 3.7 (`hasStrongCMIP_compactSubsets_tfae`), Corollary 3.8 (`IsCSmoothNorm.hasStrongCMIP`), and sharpness on the zero-dimensional space `Unit`. |
| `Papers/arxiv_2301_01974/UniformCMIP.lean` | Section 4 Theorem 4.2 (`hasStrongCUMIP_tfae`), Corollary 4.4 (`hasStrongCUMIP_compactSubsets_iff_finiteDimSubsets`), Theorem 4.6 (`hasCUMIP_iff_forall_weakStarSlice_subset_coneGen`), and implications from uniform to non-uniform intersection properties. |
| `Papers/arxiv_2301_01974/SummaryDiagrams.lean` | Classical bridges (Giles–Gregory–Sims via Baire category on $S(X^*)$, Chen–Lin, Sersouri, Whitfield–Zizler, bornological Gâteaux/Fréchet smoothness, and Mazur's smoothness theorem), Definition 2.3(d) comparison and counterexample, all 16 arrows in the Section 5 MIP and UMIP diagrams, and infinite-dimensional Hilbert / $\ell^2(\mathbb{N})$ witnesses (`lp_two_nat_joint_mazur_properties`). |
| `Papers/arxiv_2301_01974/SmoothLpOne.lean` | Clarkson's Gâteaux-smooth (hence $\mathcal{W}$-smooth) equivalent renorming `SmoothLpOne` of $\ell^1(\mathbb{N})$, non-MIP-renormability of $\ell^1(\mathbb{N})$ via Asplund spaces, and the separation $\text{strong }\mathcal{W}\text{-MIP} \not\Rightarrow \text{MIP}$ (`exists_banach_hasStrongCMIP_weakCompact_and_not_hasCMIP_bounded`). |
| `Papers/arxiv_2301_01974/VanderwerffSpace.lean` | Vanderwerff's equivalent renorming `VanderwerffSpace` of $\ell^1(\mathbb{N})$, establishing $\mathcal{W}\text{-MIP} \not\Rightarrow \text{strong }\mathcal{K}\text{-MIP}$, $\mathcal{K}\text{-MIP} \not\Rightarrow \text{strong }\mathcal{K}\text{-MIP}$, and $\mathcal{W}\text{-MIP} \not\Rightarrow \text{MIP}$ (`exists_banach_hasCMIP_weakCompact_and_not_hasStrongCMIP_compact`). |
| `Papers/arxiv_2301_01974/` | Top-level umbrella re-exporting all nine modules above. |
