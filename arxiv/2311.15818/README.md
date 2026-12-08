# Generalized Centers $(GC)$ and Restricted Center Properties in Banach Spaces (`arXiv:2311.15818v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A study on various generalizations of Generalized centers $\bm{(GC)}$ in Banach spaces*
- **Author(s)**: Syamantak Das, Tanmoy Paul
- **Copyright**: Copyright © 2023 Syamantak Das, Tanmoy Paul (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15818 (`arXiv:2311.15818v2`); DOI: https://doi.org/10.1080/02331934.2024.2410253#d1e328; arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory formalizes every compiled definition, lemma, proposition, theorem, corollary, and remark in `main.tex` (`arXiv:2311.15818v2`) inside `namespace Papers.arxiv_2311_15818`. All declarations compile with zero `sorry`s strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

During formalization of `main.tex` (`arXiv:2311.15818v2`), five minor statement discrepancies or implicit standing hypotheses were identified, accompanied by explicit counterexample witnesses and repaired theorems in Lean:

1. **Subsection 1.3 (`main.tex:227`, `arXiv:2311.15818v2`)**: The source states that for $f \in \ell_1$ with infinite support and $2\|f\|_\infty > \|f\|_1$, the hyperplane $X = \ker(f) \subseteq c_0$ satisfies $X \notin (GC)$ (citing Veselý, *Czechoslovak Math. J.* **52** (2002), 721–729). In fact, whenever $2\|f\|_\infty > \|f\|_1$ we have $\ker(f) \in (GC)$ (`Papers.arxiv_2311_15818.hasClassGC_ker_dualEquiv_of_two_mul_sup_gt`), witnessed by $f(n) = (1/3)^n$ (`Papers.arxiv_2311_15818.exists_infiniteSupport_two_mul_norm_sup_gt_and_hasClassGC_ker_c0`). Veselý's non-$(GC)$ criterion requires the reverse strict inequality $2\|f\|_\infty < \|f\|_1$, which is formalized in `Papers.arxiv_2311_15818.not_hasClassGC_ker_dualEquiv_of_two_mul_lt`, `Papers.arxiv_2311_15818.not_hasClassGC_lp_one_ker_dualEquiv_of_two_mul_lt`, and witnessed by $f(n) = (2/3)^n$ (`Papers.arxiv_2311_15818.exists_infiniteSupport_two_mul_norm_sup_lt_and_not_hasClassGC_lp_one`).
2. **Subsection 1.3 (`main.tex:229`, `arXiv:2311.15818v2`)**: The observation concluding via Theorem 2.3 that $Y$ is a central subspace of $X$ whenever $(X, Y, \mathcal{F}(X))$ has $\mathbf{wrcp}$ and $X$ admits $f$-centers omits Theorem 2.3's equal-radius condition $\operatorname{rad}_Y^f(F) = \operatorname{rad}_X^f(F)$. Without equal radii, $Y = \{y \in \ell_\infty^3 \mid y_0 + y_1 + y_2 = 0\} \subseteq \ell_\infty^3$ gives a counterexample (`Papers.arxiv_2311_15818.line_229_counterexample_without_equal_radius`). The repaired statements `Papers.arxiv_2311_15818.isCentralSubspace_of_wrcp_finite` and `Papers.arxiv_2311_15818.isCentralSubspace_of_hasRestrictedWeightedChebyshevProp_finite` include the explicit equal-radius hypothesis from Theorem 2.3.
3. **Theorem 3.2 (`main.tex:470-476`, `arXiv:2311.15818v2`)**: For the zero measure $\mu = 0$, the Bochner spaces $L_\infty(\Sigma, X)$ and $L_p(\Sigma, X)$ collapse to $\{0\}$, so the reverse implication requires the standing non-degeneracy hypothesis $\mu \neq 0$, witnessed on $\Omega = \mathrm{Unit}$, $\mu = 0$, $Y = \ker(f) \subseteq c_0$ with $f(n) = (3/4)^{n+1}$ (`Papers.arxiv_2311_15818.theorem_3_2_counterexample_zero_measure`). The forward direction is proved unconditionally (`Papers.arxiv_2311_15818.theorem_3_2_a_mp`), and `Papers.arxiv_2311_15818.theorem_3_2_a`, `Papers.arxiv_2311_15818.theorem_3_2_b` include `[NeZero μ]` for the equivalence.
4. **Theorem 3.8 (`main.tex:564-580`, `arXiv:2311.15818v2`)**: The martingale convergence step $\limsup_n \operatorname{rad}_{L_1(\Sigma_n, X)}^f(F) \le \lim_n r_f(E_n(g), F) \le r_f(g, F)$ along $E_n(g) \to g$ in norm requires continuity of $f$ on $\ell_\infty(F)$. Without continuity of $f$, `Papers.arxiv_2311_15818.theorem_3_8_counterexample_without_continuous` constructs a probability measure on $\mathbb{N}$ ($\mu\{k\} = 2^{-(k+1)}$), filtration $(\Sigma_n)$ generating $\Sigma_\infty = \top$, $F = \{g_1, 0\} \subseteq L_1(\mu, \mathbb{R})$ with $g_1(k) = (-1)^k$, and a strictly monotone, coercive $f$ with $w^*$-lower semicontinuous $r_f(\cdot, F)$ for which $f_n = 0 \in \operatorname{Cent}_{L_1(\Sigma_n, \mathbb{R})}^f(F)$ converges to $0 \notin \operatorname{Cent}_{L_1(\Sigma_\infty, \mathbb{R})}^f(F)$. The repaired theorem `Papers.arxiv_2311_15818.theorem_3_8` includes `(hf_cont : Continuous f)`.
5. **Theorem 3.9 (`main.tex:587`, `arXiv:2311.15818v2`)**: The conclusion writes $\operatorname{Cent}_{L_1(\Sigma', X^*)}(F) \neq \emptyset$ rather than $\operatorname{Cent}_{L_1(\Sigma', X^*)}^f(F) \neq \emptyset$, omitting the superscript ${}^f$ linking the conclusion to the hypotheses on $f$. As witnessed by `Papers.arxiv_2311_15818.theorem_3_9_chebyshev_ne_f_center` (for $\Omega = \mathrm{Unit}$, $\mu = \delta_{()}$, $X = \mathbb{R}$, $\Sigma' = \top$, $F = \{c_0, c_2\}$, $f(\varphi) = 3\varphi(c_0) + \varphi(c_2)$), $0 \in \operatorname{Cent}_{L_1(\Sigma', X^*)}^f(F)$ while $0 \notin \operatorname{Cent}_{L_1(\Sigma', X^*)}(F)$. The repaired theorem `Papers.arxiv_2311_15818.theorem_3_9` proves nonemptiness of $\operatorname{Cent}_{L_1(\Sigma', X^*)}^f(F)$.

## Module Structure

All paper-specific results live in `Papers/arxiv-2311.15818/` under [`Papers/arxiv_2311_15818/`](Papers/arxiv_2311_15818/):

| Module | Contents |
| :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2311_15818/Defs.lean) | Subset families ($\mathcal{F}, \mathcal{C}, \mathcal{K}, \mathcal{WC}, \mathcal{B}$), radius-function classes, `distProfile`, `radiusFun`, `restrictedRadius`, `restrictedCenters`, `weightedSupFun`, `HasRestrictedFCenterProp`, `HasRestrictedWeightedChebyshevProp` |
| [`ClassGC.lean`](Papers/arxiv_2311_15818/ClassGC.lean) | Problem 1.1 (`HasEqualRestrictedChebyshevRadius`), Hahn–Banach $\ell_\infty$-ball separation, Theorem 1.4 (`theorem_1_4`), `HasClassGC` and equivalences |
| [`SubspaceIntersection.lean`](Papers/arxiv_2311_15818/SubspaceIntersection.lean) | Central, (almost) $\mathcal{A}$-$C$-subspaces, $\mathcal{A}$-IP, $n.X.I.P.$, restricted $n.X.I.P.$, Banach ideals, Remark 1.8 |
| [`Subsection13.lean`](Papers/arxiv_2311_15818/Subsection13.lean) | Quasi-linear projections (`IsQuasiLinearProj`), equality of Chebyshev radii (`restrictedChebyshevRadius_eq_of_isQuasiLinearProj`), and nonexistence of quasi-linear projections $\ell_\infty \to c_0$ (`not_exists_isQuasiLinearProj_c0`) |
| [`VeselyC0Dual.lean`](Papers/arxiv_2311_15818/VeselyC0Dual.lean) | Sequence-space $c_0$/$\ell_1$ dual pairing, canonical `C₀(ℕ, ℝ)` isometric bridge (`c0EquivC0Subspace`, `kerDualEquivIso`), and $(GC)$ invariance under isometric equivalences and 1-complemented subspaces |
| [`VeselyCounterexample.lean`](Papers/arxiv_2311_15818/VeselyCounterexample.lean) | Line 227 `2‖f‖_∞ > ‖f‖_1` refutation + Veselý's `ker(f) ∉ (GC)` and `L₁(μ, ker(f)) ∉ (GC)` theorems on canonical `C₀(ℕ, ℝ)` (with concrete witnesses) |
| [`ACSubspaces.lean`](Papers/arxiv_2311_15818/ACSubspaces.lean) | Section 2: Theorems 2.1, 2.2, 2.3, Lemma 2.4, Corollary 2.5, Theorem 2.6 |
| [`CentralSubspaces.lean`](Papers/arxiv_2311_15818/CentralSubspaces.lean) | Section 2: Theorems 2.7, 2.8, 2.9 (including $\mathcal{F},\mathcal{K},\mathcal{B},\mathcal{P}$ instantiations), Proposition 2.10 (all 4 families), and Subsection 1.3 (`main.tex` line 229) `wrcp` observations + counterexample |
| [`FunctionSubspaces.lean`](Papers/arxiv_2311_15818/FunctionSubspaces.lean) | Section 2: Theorems 2.11 and 2.14, Corollaries 2.12 and 2.13, Proposition 2.15 (Lindenstrauss spaces, Michael selection, conditional expectation) |
| [`UniformConvexCenters.lean`](Papers/arxiv_2311_15818/UniformConvexCenters.lean) | Section 3: Amir–type weighted Chebyshev centers in $C_b(T, X)$ for uniformly convex $X$ (`theorem_3_1`) |
| [`VectorValuedCenters.lean`](Papers/arxiv_2311_15818/VectorValuedCenters.lean) | Section 3: Separable-subspace measurable selection for $\mathbf{wrcp}$ in $L_\infty(\Sigma, X)$ and $\mathscr{F}_p$-$\mathbf{rcp}$ in $L_p(\Sigma, X)$ (`theorem_3_2_a`, `theorem_3_2_b`, plus $\mu = 0$ witness) |
| [`WeakStarCenters.lean`](Papers/arxiv_2311_15818/WeakStarCenters.lean) | Section 3: Lower semicontinuity remarks (`remark_3_3_a`, `remark_3_3_b_*`, `remark_3_3_c_*`) and dual $w^*$-center existence (`proposition_3_4`) |
| [`LEmbeddedCenters.lean`](Papers/arxiv_2311_15818/LEmbeddedCenters.lean) | Section 3: $L$-embedded restricted $f$-center theorems (`theorem_3_5_a`, `theorem_3_5_b`, `corollary_3_6_a`, `corollary_3_6_b`) and norm-1 projection stability (Proposition 3.13 as `proposition_3_12`, Remark 3.14 as `remark_3_13_a`, `remark_3_13_b`) |
| [`MartingaleCenters.lean`](Papers/arxiv_2311_15818/MartingaleCenters.lean) | Section 3: Relative weak compactness of minimizing sequences (`lemma_3_7`) and martingale convergence (`theorem_3_8`, plus `theorem_3_8_counterexample_without_continuous`) |
| [`BochnerDualCenters.lean`](Papers/arxiv_2311_15818/BochnerDualCenters.lean) | Section 3: RNP dual Bochner $L_1$ centers (`theorem_3_9` + `theorem_3_9_chebyshev_ne_f_center`) and Dunford compactness (`theorem_3_10`, `theorem_3_10_necessity`) |
| [`BochnerL1Centers.lean`](Papers/arxiv_2311_15818/BochnerL1Centers.lean) | Section 3: Reflexive-subspace $L_1(\Sigma', Y)$ restricted $f$-centers via biting (`theorem_3_11_a`, Remark 3.12 as `remark_3_11_unitBall`) |
| [`BochnerLinftyCenters.lean`](Papers/arxiv_2311_15818/BochnerLinftyCenters.lean) | Section 3: Canonical embedding of $L_\infty(\Sigma, X)$ into $L_1(\Sigma, X^*)^*$ and reflexive-subspace $L_\infty$ centers (`theorem_3_11_b`) |

## Supporting Mathematical Library Modules

Paper-independent Banach-space and Bochner-measure results used by this formalization reside in `PaperLib`:

- `PaperLib.Analysis.Normed.{MStructure,LEmbedded,LindenstraussSpace}`: $M$-ideals, $L$-projections/$L$-embedded Banach spaces, and Lindenstrauss spaces ($L_1$-preduals).
- `PaperLib.Topology.ContinuousMap.MichaelSelection`: Michael's continuous selection theorem for lower hemicontinuous closed-convex set-valued maps.
- `PaperLib.MeasureTheory.Function.{BochnerMartingale,BochnerCompactness,BochnerUniformIntegrability,BochnerWeakClosed,BochnerWeakLimit,BochnerCylinderApprox,BochnerDuality,BochnerWeakConvergence,BochnerYosidaHewitt,BochnerBidualProjection}`: contractive `condExpLp` and Bochner upward martingale convergence, Kadec–Pełczyński–Rosenthal biting lemma, Dunford's relative weak compactness theorem in $L_1(\mu, X)$, weak-$*$ closedness of $L_\infty(\mu, Y) \hookrightarrow L_1(\mu, X^*)^*$, and RNP bidual projection for $L_1(\mu, X^*)$.
- `PaperLib.MeasureTheory.VectorMeasure.RadonNikodym`: Radon–Nikodým property (`MeasureTheory.HasRadonNikodymProperty`).
