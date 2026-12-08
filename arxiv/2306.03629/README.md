# Formalization of `arXiv:2306.03629` (*Equality in Degrees of Compactness: Schauder's Theorem and s-numbers*)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Asuman Güven Aksoy and Daniel Akech Thiong, *Equality in Degrees of Compactness: Schauder's Theorem and s-numbers* (`arXiv:2306.03629`), built on `Mathlib`, `TauCeti`, and `PaperLib` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

**Scope**: All sound definitions, constructions, examples, remarks, propositions, and theorems in Sections 1–3 of `main.tex` are proved under standard Lean axioms, with three local discrepancies repaired and three irreparably false claims in Section 3 formally disproved in [Errata.lean](Papers/arxiv_2306_03629/Errata.lean) (and strictly dependent items omitted below).

## Source & Attribution

- **Title**: *Equality in Degrees of Compactness: Schauder's Theorem and s-numbers*
- **Author(s)**: Asuman Güven Aksoy, Daniel Akech Thiong
- **Copyright**: Copyright © 2023 Asuman Güven Aksoy, Daniel Akech Thiong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03629 (`arXiv:2306.03629v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Repaired Local Discrepancies

Three additional local discrepancies—the repeated-$T$ typo in Definition 1.1 (`main.tex:122`), the diameter-vs-ball measure discrepancy (`main.tex:190`, `main.tex:295-297`), and the $p = \infty$ endpoint in Example 3.6 (`main.tex:389`)—are refuted by counterexample in [Errata.lean](Papers/arxiv_2306_03629/Errata.lean) and sharply repaired in [Defs.lean](Papers/arxiv_2306_03629/Defs.lean), [SNumbersDuality.lean](Papers/arxiv_2306_03629/SNumbersDuality.lean), and [RademacherScheme.lean](Papers/arxiv_2306_03629/RademacherScheme.lean); see [Formalization Notes](#formalization-notes).

## Module Map

| Module | Contents |
| :--- | :--- |
| [Papers/arxiv_2306_03629/](Papers/arxiv_2306_03629/) | Umbrella module re-exporting all six formalization modules |
| [Defs.lean](Papers/arxiv_2306_03629/Defs.lean) | $1$-indexed $s$-functions, Gelfand seminorm numbers, Hausdorff ball & Kuratowski measures of non-compactness, local reflexivity (`HasLocalReflexivity`), generalized approximation schemes (`GeneralizedApproximationScheme`), generalized Kolmogorov numbers, $Q$-compactness, $a_n(T, Q)$, $Q^{**}$, and `HasELRP` |
| [SNumbersDuality.lean](Papers/arxiv_2306_03629/SNumbersDuality.lean) | Sections 1–2 (`lpOneToCZero`, `lpOneToLpInfty`, Runde's compactness lemma, Hutton's theorem `a_n(T^*) = a_n(T)`, Kolmogorov & Gelfand duality `kol`, Astala's theorem `χ(T^*) = χ(T)`, full Hasumi–Seever duality `hasMetricLiftingProperty_strongDual_iff_finiteDimensional` and `snumber_precomp_collapse_of_lifting_of_finiteDimensional_extension`) and Proposition 3.10 (`refined_schauder_theorem`) |
| [WeightedShiftScheme.lean](Papers/arxiv_2306_03629/WeightedShiftScheme.lean) | Finite-rank scheme recovering classical Kolmogorov numbers, weighted backward shifts on `c₀(ℕ)`, boundedness iff bounded weights, `ℓ_n` scheme `Q`-compactness (`weightedBackwardShift_isQCompact`), and non-compact $Q$-compact examples (`weightedBackwardShift_qCompact_not_compact`, `unitBackwardShift_qCompact_not_compact`) |
| [RademacherScheme.lean](Papers/arxiv_2306_03629/RademacherScheme.lean) | Rademacher functions on `[0, 1]`, dyadic integral reduction, Khintchine inequalities for `1 ≤ p < ∞`, linear topological isomorphism `ℓ₂ ≃_L R_p`, the `L_{p + 1/n}` scheme, and non-compact $Q$-compact projections `P : L_p[0, 1] → R_p` for `2 ≤ p < ∞` |
| [NuclearAndDualMaps.lean](Papers/arxiv_2306_03629/NuclearAndDualMaps.lean) | Uniqueness of $1$-indexed $s$-functions on Hilbert spaces (`isOneIndexedSFunction_eq_singularValue_of_hilbert`) and `TauCeti` diagonal operators `lp.diagonalCLM` (`isOneIndexedSFunction_diagonalCLM`), canonical dual factorizations `Q_{Y*} = J_Y^* ∘ K` and `Q_X^* = e ∘ P₀ ∘ J_{X*}` via `SymmApproximation` (Remark `rem1`(b),(c)), $p$-nuclear operators and monotonicity (`pNuclearScheme`), and $\Lambda_\infty(a^k)$-nuclear schemes (`powerSeriesNuclearScheme`) |
| [Errata.lean](Papers/arxiv_2306_03629/Errata.lean) | Formal counterexamples for local discrepancies (`sFunction_add_typo_refuted`, `kuratowskiMeasureOp_id_lp_one_ne_kolmogorov`, `rademacher_lpInfty_norm_sum`, `rademacher_lpInfty_not_l2`) and standard-Lean-axioms refutations (`all_banach_have_elrp_refuted`, `elrp_scheme_nonvacuous`, `approxNumberScheme_adjoint_eq_refuted`, `schauder_qCompact_refuted`, `schauder_qCompact_symm_refuted`) |
| [Formalization Notes](#formalization-notes) | Mathematical summary of all local discrepancies, sharp repairs, and Section 3 refutations |

Shared paper-independent operator-ideal infrastructure promoted to `PaperLib`:
- [PaperLib/Analysis/OperatorIdeal/LiftingExtension.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/OperatorIdeal/LiftingExtension.lean): metric lifting/extension properties, Runde's finite-dimensional quotient compactness criterion, and precomposition/composition $s$-number identities.
- [PaperLib/Analysis/OperatorIdeal/SymmApproximation.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/OperatorIdeal/SymmApproximation.lean): canonical `ℓ₁(B_X)` surjection `fromLpOneUnitBall`, canonical dual contractions `lpOneUnitBallToDualLpInfty` and `restrictLpInftyDoubleDual`, symmetrized approximation numbers `symmApproxNumber`, and equivalence with `a_n(J_Y T Q_X)` and `c_n(T Q_X)`.

## Verification

Verified on Lean `v4.36.0` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` or custom axioms:

```bash
lake build \
  PaperLib.Analysis.OperatorIdeal.LiftingExtension \
  PaperLib.Analysis.OperatorIdeal.SymmApproximation
lake exe runLinter --no-build \
  PaperLib.Analysis.OperatorIdeal.LiftingExtension \
  PaperLib.Analysis.OperatorIdeal.SymmApproximation
lake exe module-system 'Papers.arxiv_2306_03629' \
  PaperLib.Analysis.OperatorIdeal.LiftingExtension \
  PaperLib.Analysis.OperatorIdeal.SymmApproximation
lake exe axioms --module 'Papers.arxiv_2306_03629' \
  PaperLib.Analysis.OperatorIdeal.LiftingExtension \
  PaperLib.Analysis.OperatorIdeal.SymmApproximation
```

## Formalization Notes

This document records mathematical discrepancies and refuted statements identified while formalizing Asuman Güven Aksoy and Daniel Akech Thiong, *Equality in Degrees of Compactness: Schauder's Theorem and s-numbers* (`arXiv:2306.03629`, compiled `main.tex`). All counterexamples, repairs, and refutations below are formally verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `Papers/arxiv_2306_03629/Errata.lean`.

### 1. Local Discrepancies Repaired in the Formalization

### 1.1 Subadditivity typo in Definition 1.1 (`main.tex:122`)

* **Source statement (`main.tex:122`)**: Lists condition (2) of an $s$-function as
  $s_{m+n-1}(S + T) \le s_m(T) + s_n(T)$ for $S, T \in \mathcal{L}(X, Y)$.
* **Discrepancy**: The first term on the right-hand side repeats $T$ instead of $S$. For the $1$-indexed approximation numbers on $\mathbb{R}$, taking $S = 2I$, $T = I$, and $m = n = 1$ yields $s_1(S + T) = \|3I\| = 3 > 2 = \|I\| + \|I\| = s_1(T) + s_1(T)$.
* **Formal counterexample**: `Papers.arxiv_2306_03629.sFunction_add_typo_refuted` (using `Papers.arxiv_2306_03629.HasLiteralSAddTypo`) in `Papers/arxiv_2306_03629/Errata.lean`.
* **Sharp repair**: `Papers.arxiv_2306_03629.IsOneIndexedSFunction` (`Papers/arxiv_2306_03629/Defs.lean`) records the standard Pietsch condition $s_{m+n-1}(S + T) \le s_m(S) + s_n(T)$, under which all Section 1 properties and comparisons are proved in `Papers/arxiv_2306_03629/SNumbersDuality.lean`.

### 1.2 Kuratowski (diameter) vs. Hausdorff ball measure of non-compactness (`main.tex:190`, `main.tex:295-297`)

* **Source statement (`main.tex:190`, `main.tex:295-297`)**: Calls $\gamma(T)$ "the ball measure of non-compactness" at `main.tex:190` while defining it using $\mathrm{diam}(A_k)$ (the Kuratowski measure of non-compactness), and states in the Remark at `main.tex:295-297` that $\lim_{n \to \infty} \delta_n(T) = \gamma(T)$ and $\gamma(T) = \gamma(T^*)$.
* **Discrepancy**: On $X = \ell_1(\mathbb{N}, \mathbb{R})$ with $T = \mathrm{id}_X$, the standard basis vectors satisfy $\|e_i - e_j\|_{\ell_1} = 2$ for $i \neq j$, so every finite cover of $B_X$ contains a piece of diameter at least $2$. Hence the diameter-based measure satisfies $\gamma_{\mathrm{diam}}(\mathrm{id}_{\ell_1}) \ge 2$, whereas $\delta_n(\mathrm{id}_{\ell_1}) = 1$ for all $n$.
* **Formal counterexample**: `Papers.arxiv_2306_03629.kuratowskiMeasureOp_id_lp_one_ne_kolmogorov` in `Papers/arxiv_2306_03629/Errata.lean`.
* **Sharp repair**: `Papers.arxiv_2306_03629.ballMeasureSet` and `Papers.arxiv_2306_03629.ballMeasureOp` (`Papers/arxiv_2306_03629/Defs.lean`) formalize the Hausdorff ball measure of non-compactness $\chi(T)$ using finite covers by balls of radius $r$, for which $\lim_{n \to \infty} \delta_n(T) = \chi(T)$ and Astala's duality $\chi(T^*) = \chi(T)$ hold and are formalized in `Papers/arxiv_2306_03629/SNumbersDuality.lean`.

### 1.3 Endpoint $p = \infty$ in the Rademacher embedding (`main.tex:389`)

* **Source statement (`main.tex:389`)**: States $\ell_2 \approx \{r_n(t)\} \subset L_p[0, 1]$ for all $1 \le p \le \infty$.
* **Discrepancy**: Khintchine's inequality and the linear topological isomorphism $\ell_2 \simeq_L R_p$ hold for every $1 \le p < \infty$, but both fail at the endpoint $p = \infty$. In $L_\infty[0, 1]$, any finite linear combination of Rademacher functions satisfies $\left\|\sum_{k=0}^{N-1} c_k r_k\right\|_{L_\infty[0,1]} = \sum_{k=0}^{N-1} |c_k|$, so $R_\infty \simeq \ell_1$ does not satisfy Khintchine's upper bound $\le B\left(\sum_{k=0}^{N-1} c_k^2\right)^{1/2}$ and has non-separable strong dual, preventing any continuous linear isomorphism $\ell_2 \simeq_L R_\infty$.
* **Formal counterexample**: `Papers.arxiv_2306_03629.rademacher_lpInfty_norm_sum` and `Papers.arxiv_2306_03629.rademacher_lpInfty_not_l2` in `Papers/arxiv_2306_03629/Errata.lean`.
* **Sharp repair**: `Papers.arxiv_2306_03629.khintchine_inequality`, `Papers.arxiv_2306_03629.rademacherEquivL2`, `Papers.arxiv_2306_03629.rademacherProjection_isQCompactOp`, and `Papers.arxiv_2306_03629.rademacherProjection_not_isCompactOperator` (`Papers/arxiv_2306_03629/RademacherScheme.lean`) formalize the sharp finite-exponent range $1 \le p < \infty$ (and $2 \le p < \infty$ for the non-compact $Q$-compact projection).

### 2. Irreparably False Section 3 Claims (Disproved Under Standard Lean Axioms)

### 2.1 Universal ELRP claim (Note after Definition 3.15, `main.tex:687`)

* **Source statement (`main.tex:687`)**: "Note that ELRP is an analogue of local reflexivity principle which is possessed by all Banach spaces."
* **Discrepancy**: Not every Banach space and generalized approximation scheme satisfies the Extended Local Reflexivity Property (`HasELRP` at `main.tex:679-686`). Take $X = c_0(\mathbb{N}, \mathbb{R})$ with the trivial zero scheme $Q_n = \{\{0\}\}$, let $\Phi \in c_0(\mathbb{N})^*{}^*$ be the functional $\Phi(f) = \sum_{n=0}^\infty f(e_n)$, and take $C = \{\Phi\} \cup \{J(e_n) : n \in \mathbb{N}\}$ and $F = \{0\}$. Any bounded operator $P \colon \mathrm{span}(F \cup C) \to c_0(\mathbb{N})$ fixing $C \cap J(X)$ satisfies $P(\Phi) \in c_0(\mathbb{N})$, so choosing $N$ with $|(P\Phi)(N)| < 1/4$ gives $\|P(\Phi - 2 J(e_N))\| > 7/4$, whereas $\|\Phi - 2 J(e_N)\| \le 1$, contradicting $\|P\| \le 1 + 1/4$.
* **Formal disproof**: `Papers.arxiv_2306_03629.all_banach_have_elrp_refuted` in `Papers/arxiv_2306_03629/Errata.lean`.

### 2.2 Theorem 3.16 claiming $a_n(T, Q) = a_n(T^*, Q^*)$ under ELRP and separable range (`main.tex:689-714`)

* **Source statement (`main.tex:689-691`)**: "Suppose $(X, Q_n)$ has ELRP and $T \in \mathcal{L}(X)$ has separable range. Then for each $n$ we have $a_n(T, Q) = a_n(T^*, Q^*)$."
* **Discrepancy**: First, `main.tex:674-677` defines the bidual scheme $Q^{**}_n = J(Q_n)$ without defining $Q^*$ on $X^*$. Second, even if $Q^*$ is allowed to be *any* generalized approximation scheme `QStar` on $X^*$, the equality fails under all hypotheses of the theorem. Let $X = \ell_2^2$ (`EuclideanSpace ℝ (Fin 2)`) with `spanE0Scheme` ($Q_0 = \{\{0\}\}$ and $Q_{n+1} = \{V \le \mathrm{span}\{e_0\}\}$). Every operator $T \in \mathcal{L}(X)$ has separable range and `(X, spanE0Scheme)` satisfies `HasELRP` (jointly witnessed by `Papers.arxiv_2306_03629.elrp_scheme_nonvacuous`). Taking $T_1(x_0, x_1) = (x_0, 0)$ and $T_3(x_0, x_1) = (0, x_0) = U \circ T_1$ (where $U$ swaps the two coordinates isometrically), we have $a_1(T_1, Q) = 0$ and $a_1(T_3, Q) = 1$, whereas $T_3^* = T_1^* \circ U^*$ with $U^*$ a surjective linear isometry implies $a_n(T_3^*, Q^*) = a_n(T_1^*, Q^*)$ for every generalized approximation scheme $Q^*$ on $X^*$. In the source proof (`main.tex:693-710`), $a_n(T^*, Q^*) \le a_n(T, Q)$ presupposes compatibility between $Q$ and $Q^*$, and $B(X^{**}) \in Q_n^{**}$ (`main.tex:694`) does not guarantee that $(P \circ B \circ J)(X)$ lies in $Q_n$ because $P$ is only prescribed to fix $C \cap X$.
* **Formal witnesses and disproof**: `Papers.arxiv_2306_03629.elrp_scheme_nonvacuous` (joint non-vacuity) and `Papers.arxiv_2306_03629.approxNumberScheme_adjoint_eq_refuted` in `Papers/arxiv_2306_03629/Errata.lean`.

### 2.3 Theorem 3.13 ("Schauder's theorem for $Q$-compact operators") claiming $\tau_n(T^*, Q^*) = \tau_n(T, Q)$ (`main.tex:645-665`)

* **Source statement (`main.tex:645-650`)**: "Let $T \in \mathcal{L}(X, Y)$ with $X, Y$ are arbitrary Banach spaces, and let $Q = (Q_n(X))$ be a generalized approximation scheme on $X$. Then $\tau_n(T^*, Q^*) = \tau_n(T, Q)$ for all $n$."
* **Discrepancy**: The statement attaches $Q = (Q_n(X))$ to the domain $X$ of $T \colon X \to Y$ (contrary to `main.tex:353-360`, where $\delta_n(T; Q)$ takes a scheme on the codomain), leaves $c_n(\cdot, Q)$, $\tau_n(\cdot, Q)$, and $Q^*$ undefined prior to `main.tex:645`, and alternates between $\tau_n(T, Q) = c_n(TQ_X, Q)$ (`main.tex:630`) and $\delta_n(J_Y T, Q) = t_n(T, Q)$ (`main.tex:657`). Even when $Y = X = \ell_2^2$ with `spanE0Scheme`, the pair $(T_1, T_3 = U \circ T_1)$ satisfies $T_3^*(B_{X^*}) = T_1^*(U^*(B_{X^*})) = T_1^*(B_{X^*})$, so $\delta_1(T_1^*, Q^*) = \delta_1(T_3^*, Q^*)$ (and likewise after composing with $J_{X^*}$ or $Q_{X^*}$) for *every* generalized approximation scheme $Q^*$ on $X^*$ or $\ell_\infty(B_{X^{**}})$, whereas $\delta_1(T_1, Q) = 0 \ne 1 = \delta_1(T_3, Q)$ (and likewise for $\delta_1(J_X T_i, J_X(Q))$ and $\delta_1(T_i Q_X, Q)$).
* **Formal disproofs**: `Papers.arxiv_2306_03629.schauder_qCompact_refuted` (under the generalized Kolmogorov formulation) and `Papers.arxiv_2306_03629.schauder_qCompact_symm_refuted` (under symmetrized $\ell_\infty(B_{X^{**}})$ and $\ell_1(B_X)$ formulations) in `Papers/arxiv_2306_03629/Errata.lean`.
* **Dependent items omitted**: Theorem 3.13 (`main.tex:645-665`), Definition 3.11 of $Q$-symmetric compact operators (`main.tex:619-621`, $\lim_{n \to \infty} \tau_n(T, Q) = 0$), and parts (a) and (d) of Remark 3.12 (`rem1`, `main.tex:630, 636`, relying on the undefined $\tau_n(\cdot, Q)$ / $c_n(\cdot, Q)$ / $Q^*$) are omitted from `SNumbersDuality.lean`; the sound identities in Remark 3.12 (`rem1`) parts (b) and (c) (`main.tex:632-634`) and Proposition 3.10 (`main.tex:592-596`) are formalized in full.
