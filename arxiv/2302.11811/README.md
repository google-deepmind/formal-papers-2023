# Ordered Normed Spaces of Functions of Bounded Variation (`arXiv:2302.11811v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Amit Kumar**, *"Ordered normed spaces of functions of bounded variation"*, `arXiv:2302.11811` (`arXiv:2302.11811v1`, 2023).

## Formalization Notes

The notes below record three statement discrepancies encountered while formalizing Amit Kumar, *"Ordered normed spaces of functions of bounded variation"*, `arXiv:2302.11811` (`arXiv:2302.11811v1`, 2023), together with machine-checked counterexamples satisfying all standing assumptions of the paper and the corresponding amended theorems in `namespace Papers.arxiv_2302_11811`.

---

### 1. Theorem 3.7 (`main.tex` lines 267–282): Subinterval Converse and Additivity over Non-Linearly Ordered Domains

- **Source location (`arXiv:2302.11811v1`)**: Section 3, Theorem 3.7 (lines 267–282), under the standing Section 3 setup (line 148) where $\mathbb{X}$ is a general real ordered vector space and $x \le z \le y$ in $\mathbb{X}$.
- **Note**: Theorem 3.7 states that for any Dedekind-complete vector lattice $\mathbb{Y}$ and $x \le z \le y$ in $\mathbb{X}$, $f \in \mathcal{BV}[x, y]$ if and only if $f \in \mathcal{BV}[x, z]$ and $f \in \mathcal{BV}[z, y]$, with $\mathcal{V}(f, x, y) = \mathcal{V}(f, x, z) + \mathcal{V}(f, z, y)$. In the converse step (line 275), given an arbitrary partition $\mathcal{P}$ of $[x, y]$, the proof sets $\mathcal{P}^* = \mathcal{P} \cup \{z\}$ and treats $\mathcal{P}^*$ as a strictly ordered partition of $[x, y]$. When $\mathbb{X}$ is not linearly ordered on $[x, y]$ — for instance $\mathbb{X} = \mathbb{R} \times \mathbb{R}$ with coordinatewise order and $x = (0, 0) \le z = (0, 1) \le y = (1, 1)$ — the partition $\mathcal{P} = \{(0, 0) < (1, 0) < (1, 1)\}$ passes through $(1, 0)$, which is incomparable with $z = (0, 1)$, so $\mathcal{P} \cup \{z\}$ is not a chain.
- **Counterexamples (`Papers/arxiv_2302_11811/BoundedVariation.lean`)**:
  - `Papers.arxiv_2302_11811.not_totalVar_additivity_prod_real`: on $\mathbb{X} = \mathbb{R} \times \mathbb{R}$ and $\mathbb{Y} = \mathbb{R}$, the indicator $f = \mathbf{1}_{\{(1, 0)\}}$ on $[x, y] = [0, 1]^2$ is the difference of two monotone functions (hence $f \in \mathcal{BV}[x, y]$) with $\mathcal{V}(f, x, y) = 2$, whereas its restrictions to $[x, z] = \{0\} \times [0, 1]$ and $[z, y] = [0, 1] \times \{1\}$ vanish identically, giving $\mathcal{V}(f, x, z) + \mathcal{V}(f, z, y) = 0 \ne 2$.
  - `Papers.arxiv_2302_11811.not_isBV_of_restrict_prod_real`: on the same interval, $f(u, v) = u^{-1}$ on $(0, 1] \times \{0\}$ and $0$ elsewhere has identically zero (hence $\mathcal{BV}$) restrictions to $[x, z]$ and $[z, y]$, yet is unbounded and therefore not in $\mathcal{BV}[x, y]$.
- **Amended statements (`Papers/arxiv_2302_11811/BoundedVariation.lean`)**:
  - Forward restriction and superadditivity $\mathcal{V}(f, x, z) + \mathcal{V}(f, z, y) \le \mathcal{V}(f, x, y)$ hold unconditionally in any partially ordered domain (`IsBV.restrictLeft`, `IsBV.restrictRight`, `IsBV.totalVar_restrict_add_le`).
  - Full subinterval equivalence and additivity hold whenever $z$ is comparable with every point of $[x, y]$ (`isBV_iff_restrictLeft_and_restrictRight`, `totalVar_eq_add_of_comparable`), in particular whenever $[x, y]$ is a chain (`isBV_iff_of_isChain`, `totalVar_eq_add_of_isChain`) and unconditionally over any linearly ordered domain such as $\mathbb{X} = \mathbb{R}$ (`isBV_iff_restrict`, `totalVar_eq_add`).

---

### 2. Theorem 4.5(4) (`main.tex` lines 410–413 and 448–458): Norm Incompleteness under the Supremum Norm in the $AM$-Space Claim

- **Source location (`arXiv:2302.11811v1`)**: Section 4, Theorem 4.5(4) (lines 410–413 and 448–458), relative to the Section 2 definition of an $AM$-space (lines 94–98).
- **Note**: Section 2 (lines 94–98) defines an $AM$-space to be a vector lattice equipped with a norm under which it is a **Banach space** (norm-complete) and satisfies solidness ($|x| \le |y| \implies \|x\| \le \|y\|$) together with $\|x \vee y\| = \max\{\|x\|, \|y\|\}$ on the positive cone. Theorem 4.5(4) states that when $\mathbb{Y}$ is a Dedekind-complete $AM$-space, $(\mathcal{BV}[x, y], \mathcal{BV}^+, f_0, |\cdot|)$ equipped with the order-unit supremum norm $\|f\|_0 = \|f\|_\infty$ also forms an $AM$-space (and an absolute order unit space). While solidness, the $AM$-norm identity, and the absolute order unit space condition $\perp = \perp_\infty^a$ hold unconditionally, $(\mathcal{BV}[x, y], \|\cdot\|_\infty)$ is not norm-complete on infinite intervals such as $[0, 1] \subseteq \mathbb{R}$: uniform limits of functions of bounded variation need not have bounded variation.
- **Counterexamples (`Papers/arxiv_2302_11811/PointwiseOrder.lean`)**:
  - `Papers.arxiv_2302_11811.not_completeSpace_bvSup_unitInterval_real` and `Papers.arxiv_2302_11811.not_isAMSpace_bvSup_unitInterval_real` (bundled together in `Papers.arxiv_2302_11811.bvSup_unitInterval_real_counterexample`): for $\mathbb{X} = \mathbb{R}$, $[x, y] = [0, 1]$, and $\mathbb{Y} = \mathbb{R}$ (which is a Dedekind-complete $AM$-space and absolute order unit space with $e = 1$), the finite sums $s_N = \sum_{k < N} \frac{1}{k+1}\mathbf{1}_{\{1/(2(k+1))\}}$ belong to $\mathcal{BV}[0, 1]$ and form a Cauchy sequence in `BVSup 0 1 zero_le_one ℝ`, yet have no limit in $\mathcal{BV}[0, 1]$ because any uniform limit has variation dominating the divergent harmonic partial sums.
- **Amended statements (`Papers/arxiv_2302_11811/PointwiseOrder.lean`)**:
  - Solidness (`BVSup.instHasSolidNorm`), the $AM$-norm identity (`BVSup.instHasAMNorm`), $\perp = \perp_\infty^a$ (`BVSup.algOrth_iff_absInftyOrth`), and the absolute order unit space structure (`BVSup.isAbsoluteOrderUnitSpace`) are proved unconditionally for all ordered intervals $[x, y]$.
  - Banach completeness and the full $AM$-space structure hold whenever the interval $[x, y]$ is finite (`BVSup.completeSpace_of_finite`, `BVSup.isAMSpace_of_finite`), whereas Banach completeness on arbitrary intervals holds under the stronger variation norm $\|\cdot\|_{\mathcal{BV}}$ of Theorem 4.8 (`BVNormed.completeSpace`).

---

### 3. Theorem 4.6(5) (`main.tex` line 473 vs proof line 513): Reversed Order Hypothesis $h - g \in \mathcal{BV}_0^+$ vs $g - h \in \mathcal{BV}_0^+$

- **Source location (`arXiv:2302.11811v1`)**: Section 4, Theorem 4.6(5) (statement on line 473 vs proof on line 513).
- **Note**: Line 473 states that for $f, g, h \in \mathcal{BV}_0^+$ satisfying $|f - g|_{\mathcal{V}} = f + g$ and $h - g \in \mathcal{BV}_0^+$, one has $|f - h|_{\mathcal{V}} = f + h$. In contrast, the proof on line 513 explicitly begins *"Assume that $g - h \in \mathcal{BV}_0^+$ and $|f - g|_{\mathcal{V}} = f + g$"*, matching the hereditary orthogonality condition $0 \le z \le y$ of Definition 2.1(d) (line 108). Under the printed inequality $h - g \in \mathcal{BV}_0^+$ ($g \le_0 h$), $|f - h|_{\mathcal{V}} = f + h$ fails even for non-constant functions on $[0, 1] \subseteq \mathbb{R}$ with $\mathbb{Y} = \mathbb{R}$.
- **Counterexample (`Papers/arxiv_2302_11811/VariationOrder.lean`)**:
  - `Papers.arxiv_2302_11811.not_varModulus_orth_of_sub_mem_monotoneCone`: on $[0, 1] \subseteq \mathbb{R}$ with $\mathbb{Y} = \mathbb{R}$, taking $f(t) = 1$, $g(t) = t$, and $h(t) = 1 + t$ in $\mathcal{BV}_0^+[0, 1]$ gives $|f - g|_{\mathcal{V}}(t) = 1 + t = (f + g)(t)$ and $h - g = 1 \in \mathcal{BV}_0^+$, while $|f - h|_{\mathcal{V}}(t) = t \ne 2 + t = (f + h)(t)$.
- **Amended statement (`Papers/arxiv_2302_11811/VariationOrder.lean`)**:
  - Replacing $h - g \in \mathcal{BV}_0^+$ with the proof's intended hypothesis $g - h \in \mathcal{BV}_0^+$ ($0 \le_0 h \le_0 g$), `BV.varModulus_sub_eq_add_of_mem_monotoneCone` proves $|f - h|_{\mathcal{V}} = f + h$ unconditionally over any partially ordered domain.

## Source & Attribution

- **Title**: *Ordered normed spaces of functions of bounded variation*
- **Author(s)**: Amit Kumar
- **Copyright**: Copyright © 2023 Amit Kumar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11811 (`arXiv:2302.11811`, `arXiv:2302.11811v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

Every formalizable definition, lemma, proposition, theorem, and corollary in Sections 2–4 of `arXiv:2302.11811v1` is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). No custom axioms, external megatheorems, or unproven conjecture hypotheses are used. All declarations specific to this paper reside in `namespace Papers.arxiv_2302_11811` under `Papers/arxiv_2302_11811/`.

Three minor statement discrepancies in `arXiv:2302.11811v1` (in Theorem 3.7 on non-linearly ordered domains, in the Banach-completeness clause of Theorem 4.5(4) under the supremum norm, and a sign reversal $h - g \in \mathcal{BV}_0^+$ vs $g - h \in \mathcal{BV}_0^+$ between the statement and proof of Theorem 4.6(5)) are documented in `## Formalization Notes` together with machine-checked counterexamples and sharp amended theorems.

## Section-to-Module Mapping

| Paper Section (`main.tex`) | Lean Module | Mathematical Content |
|:--- |:--- |:--- |
| Section 2 (lines 81–145) | `Papers/arxiv_2302_11811/Preliminaries.lean` | Proper and generating cones, Archimedean cones, order-unit norm and `WithOrderUnitNorm`, `IsOrderUnitSpace`, Banach completeness of Dedekind-complete order-unit vector lattices, `IsOrderedNormedSpace`, `IsAMSpace`, Karn's `AbsolutelyOrderedSpace` (Def. 2.1), $y \dot{\vee} z$ four-way equivalence `dotSup_tfae` (Thm. 2.2), algebraic and $\infty$-orthogonalities (`AlgOrth`, `InftyOrth`, `AbsInftyOrth`, Def. 2.3), and `IsAbsoluteOrderUnitSpace` (Def. 2.4). |
| Section 3 (lines 148–169) | `Papers/arxiv_2302_11811/Partitions.lean` | Ordered interval endpoints (`leftPt`, `rightPt`), strictly increasing partitions `Partition x y`, refinement order, concatenation and comparable-point splitting, adjacent-pair sums `Partition.pairSum`, variation sums `Partition.sum`, and refinement monotonicity (Prop. 3.1). |
| Section 3 (lines 171–293) | `Papers/arxiv_2302_11811/BoundedVariation.lean` | Bounded variation predicate `IsBV`, total variation `totalVar`, bundled space `BV x y hxy Y` (Def. 3.2), endpoint inequality (Cor. 3.3), boundedness and vector-lattice algebra of $\mathcal{BV}[x, y]$ (Thm. 3.4), monotone and $|\cdot|$-preserving linear maps (Prop. 3.5, Cor. 3.6), subinterval restriction, variation additivity, and $\mathbb{R}^2$ counterexamples (Thm. 3.7), and characterization of zero total variation (Lemma 3.8). |
| Section 4 (lines 298–396) | `Papers/arxiv_2302_11811/VariationFunction.lean` | Positive and negative partition sums and variations `posVar`, `negVar` with $\mathcal{V}(f) = \mathcal{V}^+(f) + \mathcal{V}^-(f)$ (Prop. 4.1), variation function $\mathcal{V}_f$ (`variationFun`, `BV.variation`, Def. 4.2), Jordan decomposition $f = f(x) + \mathcal{V}_f^+ - \mathcal{V}_f^-$ (Thm. 4.3), and variation function inequalities (Cor. 4.4). |
| Section 4 (lines 398–459) | `Papers/arxiv_2302_11811/PointwiseOrder.lean` | Pointwise positive cone $\mathcal{BV}^+$, supremum norm `BV.supNorm`, order-unit carrier `BVSup`, unconditional `HasSolidNorm`, `HasAMNorm`, and `IsAbsoluteOrderUnitSpace` structure, finite-interval $AM$-space theorem, and unit-interval incompleteness counterexamples (Thm. 4.5). |
| Section 4 (lines 461–529) | `Papers/arxiv_2302_11811/VariationOrder.lean` | Nonnegative monotone cone $\mathcal{BV}_0^+$ (`BV.monotoneCone`), variation order $\le_0$ (`BV.varLe`, `BVVarOrder`), variation modulus $|f|_{\mathcal{V}} = |f(x)| + \mathcal{V}_f$ (`BV.varModulus`), hereditary orthogonality and counterexample, binary operations $f \dot{\vee} g$ and $f \dot{\wedge} g$ (Thm. 4.6), and infimum supremum-gauge norm `BV.varSupGaugeNorm` / `BVVarSupGauge` (Cor. 4.7). |
| Section 4 (lines 530–569) | `Papers/arxiv_2302_11811/VariationNorms.lean` | Total-variation norm $\|f\|_{\mathcal{BV}} = \||f(x)| + \mathcal{V}(f)\|$ (`BV.bvNorm`), carrier `BVNormed`, ordered normed space structure and Banach completeness (Thm. 4.8), infimum variation-gauge norm `BV.varBVGaugeNorm` / `BVVarBVGauge` (Cor. 4.9), and joint non-vacuity witness `intended_domain_joint_nonvacuity` on $[0, 1] \subseteq \mathbb{R}$ with codomain `Fin 2 → ℝ`. |
