# On the spectra of multidimensional normal discrete Hausdorff operators (`arXiv:2307.03271v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of A. R. Mirotin, *"On the spectra of multidimensional
normal discrete Hausdorff operators"* (`arXiv:2307.03271v2`, 2023-07-06).

## Source & Attribution

- **Title**: *On the spectra of multidimensional normal discrete Hausdorff operators*
- **Author(s)**: A. R. Mirotin
- **Copyright**: Copyright © 2023 A. R. Mirotin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03271 (`arXiv:2307.03271`, pinned to `arXiv:2307.03271v2`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Completeness & Errata**: Every definition, construction, lemma, theorem, corollary, remark,
  and example in `main.tex` (`arXiv:2307.03271v2`) is formalized
  on canonical `Mathlib` and `PaperLib` carriers (`EuclideanSpace ℝ (Fin d)`, `Matrix`, `Lp ℂ p
  volume`, `ContinuousLinearMap`, `spectrum`, `pointSpectrum`, `weylSpectrum`). Four minor
  repairs and sharpenings are documented in [Formalization Notes](#formalization-notes).

## Module Map

### Supporting `PaperLib/` Leaves

- `PaperLib/Analysis/Fredholm/NormalWeyl.lean`: Browder/Fredholm equivalence and Weyl spectrum
  $\sigma_{ew}(T) = \sigma(T) \setminus \pi_{00}(T)$ for normal operators on complex Hilbert spaces.
- `PaperLib/Analysis/SubnormalOperator/Spectrum.lean`: Conway II.2.11 spectral inclusion and hole
  filling for minimal normal extensions, plus rotational invariance.
- `PaperLib/Analysis/Spectral/NormalPerturbation.lean`: Kato IV.3.6 Hausdorff distance bound
  `hausdorffDist (spectrum ℂ S) (spectrum ℂ T) ≤ ‖S - T‖` for commuting normal operators.
- `PaperLib/Topology/MetricSpace/HausdorffConnected.lean`: Kuratowski §42/§46 connectedness
  preservation under Hausdorff distance limits.
- `PaperLib/Analysis/Semigroups/BoundedOrbitSpectrum.lean`: Daleckii–Krein II.3.1, II.3.2, and
  II.4.1 spectral criteria for bounded solutions and bounded uniqueness of abstract differential
  equations.

### Paper Formalization (`Papers/arxiv_2307_03271/`)

- `Papers/arxiv_2307_03271/`: Root export importing all 11 paper modules.
- [Basic.lean](Papers/arxiv_2307_03271/Basic.lean): Discrete Hausdorff operators $\mathcal{H}_{c, A}$ on
  $L^p(\mathbb{R}^d)$ ($1 \le p \le \infty$), Hausdorff weight $N_p(c, A)$, boundedness Lemma 2.2(i),
  truncations $\mathcal{H}_{c, A}^{(n)}$, normality, and parity involution $J$.
- [BoundednessSharpness.lean](Papers/arxiv_2307_03271/BoundednessSharpness.lean): Converse necessity and quantitative lower
  bound $N_p(c, A) \le C$ for Lemma 2.2(ii), plus unbounded counterexamples.
- [HyperoctantMellin.lean](Papers/arxiv_2307_03271/HyperoctantMellin.lean): Hyperoctant decomposition, log-polar
  change-of-variables, and the unitary Mellin–Fourier equivalence
  $W : L^2(\mathbb{R}^d) \simeq_{\mathrm{li}} L^2(\mathbb{R}^d; \mathbb{C}^{2^d})$.
- [Symbol.lean](Papers/arxiv_2307_03271/Symbol.lean): Matrix symbol $\Phi$, scalar symbol $\varphi$, conjugate scalar symbol
  $\varphi^*$, and simultaneous orthogonal diagonalization of commuting self-adjoint matrices.
- [ForumSpectral.lean](Papers/arxiv_2307_03271/ForumSpectral.lean): Unitary conjugation invariance of spectra and norms,
  plus `[Forum]` Theorem 1 (spectral characterization via $\Phi$) and Corollary 3 (operator norm).
- [ForumPosNegDef.lean](Papers/arxiv_2307_03271/ForumPosNegDef.lean): `[Forum]` Corollaries 7 and 8 for positive- and
  negative-definite perturbation matrices.
- [ForumPointSpectrum.lean](Papers/arxiv_2307_03271/ForumPointSpectrum.lean): Point spectrum $\sigma_p(\mathcal{H}_{c, A})$
  criterion via positive-measure level sets $E(\lambda) = \{s : \det(\lambda I - \Phi(s)) = 0\}$.
- [MainTheorems.lean](Papers/arxiv_2307_03271/MainTheorems.lean): Rotational invariance (`theorem_1_i`, Kronecker
  approximation + Kato perturbation) and common-eigenvalue rigidity (`theorem_1_ii`, real-analytic
  identity principle).
- [MainCorollaries.lean](Papers/arxiv_2307_03271/MainCorollaries.lean): Remarks 1–2 (essentiality of $\mathbb{Z}$-linear
  independence and empty residual spectrum) and Corollaries 3.5–3.9 (`corollary_1_subnormal_rotInvariant`,
  `corollary_2_not_isSelfAdjoint`, `corollary_3_weylSpectrum`, `corollary_4_posDef`,
  `corollary_5_negDef`), with rank-1 compact-perturbation counterexamples.
- [ScalarDiagonal.lean](Papers/arxiv_2307_03271/ScalarDiagonal.lean): Theorem 3.10 (`theorem_2_i`, `theorem_2_ii`) for scalar
  dilations $A(k) = a(k) I_d$, literal-set vs. indexed-family counterexample, Remark 3
  (`remark_3_connectedness`, `remark_3_connectedness_negDef`), and Corollaries 3.11–3.12
  (`corollary_6_posDef_pointSpectrum`, `corollary_7_negDef_pointSpectrum`).
- [Examples.lean](Papers/arxiv_2307_03271/Examples.lean): Joint non-vacuity witnesses (`nonvacuous_joint_posDef_witness`)
  and Section 4 Examples 1–6 (multi-pantograph equation, 2D cell-growth FPDE with `α = 1`
  counterexample and `α ≠ 1` repair, Rossovskii operator, and first-/second-order/inhomogeneous
  pantograph PDEs).

## Formalization Notes

This note records four repairs and sharpenings made while formalizing A. R. Mirotin,
*"On the spectra of multidimensional normal discrete Hausdorff operators"* (`arXiv:2307.03271v2`,
`main.tex`). For the three items where the literal preprint wording admits a counterexample
(items 1–3), both an explicit counterexample to the literal formulation and a sharp repair are
formalized; for item 4 (Example 6), where the literal implication is true, the redundant
non-annulus hypothesis is dropped and shown to be unnecessary via an explicit witness, all
proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

1. **Literal invariance of the whole spectrum under compact perturbations in Corollary 3.8 (`main.tex:453`), Corollary 3.9 (`main.tex:467`), and Theorem 3.10(ii) (`main.tex:520`)**
   - **Preprint statement**: After proving $\sigma_{ew}(\mathcal{H}_{c, A}) = \sigma(\mathcal{H}_{c, A})$, the paper writes: *"In particular, $\sigma(\mathcal{H}_{c, A})$ is invariant under compact perturbations of $\mathcal{H}_{c, A}$"* (or $\sigma(\mathcal{H}_{c, a})$).
   - **Discrepancy**: For any bounded operator $T$ on a nonzero Hilbert space, a rank-1 compact perturbation $K$ can create an eigenvalue outside $\sigma(T)$ (specifically $\mu = \|T\| + 1 \in \sigma_p(T + K) \setminus \sigma(T)$), so $\sigma(T + K) \neq \sigma(T)$ even though $\sigma_{ew}(T + K) = \sigma_{ew}(T) = \sigma(T)$.
   - **Formalization**:
     - Counterexamples: `Papers.arxiv_2307_03271.exists_rankOne_compact_spectrum_ne`, `Papers.arxiv_2307_03271.corollary_4_compact_perturbation_counterexample`, and `Papers.arxiv_2307_03271.theorem_2_ii_compact_perturbation_counterexample`.
     - Sharp repairs: `Papers.arxiv_2307_03271.corollary_4_posDef`, `Papers.arxiv_2307_03271.corollary_5_negDef`, and `Papers.arxiv_2307_03271.theorem_2_ii` prove `weylSpectrum ℂ (H + K) = spectrum ℂ H` for every compact operator $K$.

2. **Unordered set vs. indexed family in Theorem 3.10(ii) (`main.tex:517`)**
   - **Preprint statement**: Theorem 3.10(ii) assumes *"Let the set $\{\log|a(k)| : k \in \mathbb{Z}\}$ be linear independent over $\mathbb{Z}$."*
   - **Discrepancy**: Set comprehension deduplicates repeated values of $k \mapsto \log |a(k)|$. For instance, with $a(k) = 2$ for $k \le 0$, $a(k) = -2$ for $k \ge 1$, and $c(0) = c(1) = \sqrt{2}$ ($0$ elsewhere), the set $\{\log|a(k)| : k \in \mathbb{Z}\} = \{\log 2\}$ is $\mathbb{Z}$-linearly independent, yet Kronecker approximation requires the *indexed family* $(\log |a(k)|)_{k \in \mathbb{Z}}$ to be $\mathbb{Z}$-linearly independent; here $\sigma(\mathcal{H}_{c, a}) = \{0\} \cup \{|z| = 2\}$ is disconnected and neither an annulus nor a disc.
   - **Formalization**:
     - Counterexample: `Papers.arxiv_2307_03271.theorem_2_ii_literal_set_counterexample` proves that `{log |a(k)| : k ∈ ℤ} = {log 2}` is `ℤ`-linearly independent while `σ(H_{c,a}) = {0} ∪ {|z| = 2}` is disconnected and neither an annulus nor a disc.
     - Sharp repair: `Papers.arxiv_2307_03271.theorem_2_ii` assumes `LinearIndependent ℤ (fun k : ℤ ↦ Real.log |a k|)`.

3. **Missing $\alpha \neq 1$ hypothesis in Example 2 (`main.tex:695–702`)**
   - **Preprint statement**: For the 2D cell-growth operator $f(x, t) \mapsto c(0) f(x, t) + c(1) f(\alpha x, t)$ with $q > 0, \alpha > 0$ and $A(0) = I_2$, $A(1) = \mathrm{diag}(\alpha, 1)$, Example 2 asserts that the spectrum is the circle $\{z \in \mathbb{C} : |z - c(0)| = |c(1)| / \sqrt{\alpha}\}$.
   - **Discrepancy**: When $\alpha = 1$, $A(1) = I_2$ so the operator equals $(c(0) + c(1)) I$ with singleton spectrum $\{c(0) + c(1)\}$, which differs from the circle $\{|z - c(0)| = |c(1)|\}$ whenever $c(1) \neq 0$.
   - **Formalization**:
     - Counterexample: `Papers.arxiv_2307_03271.example_2_alpha_one_counterexample` proves at `c₀ = 0, c₁ = 1, α = 1` that `spectrum ℂ H = {1}` and `spectrum ℂ H ≠ Metric.sphere 0 1`.
     - Sharp repair: `Papers.arxiv_2307_03271.example_2_cell_growth_spectrum` proves the circle characterization under `0 < α` and `α ≠ 1`.

4. **Redundant non-annulus hypothesis in Example 6 (`main.tex:759–768`, Eq. (4.2))**
   - **Preprint statement**: Under the assumptions of Theorem 3.4(i) with $\mathcal{H}_{c, A} \neq O$ and compact $K$, Example 6 states that $u'(t) = (\mathcal{H}_{c, A} + K) u(t) + f(t)$ *"does not enjoy the bounded uniqueness property if $\sigma(\mathcal{H}_{c, A})$ is not an annulus (or a disc)."*
   - **Strengthening**: While Daleckii–Krein Theorem II.4.1's *sufficiency* equivalence uses disconnectedness/complement assumptions, the *necessity* implication (bounded uniqueness implies $\sigma(T) \cap i\mathbb{R} = \varnothing$) holds for every bounded operator without disconnectedness (`ContinuousLinearMap.notMem_spectrum_imag_of_hasBoundedUniqueness`). Consequently, bounded uniqueness fails unconditionally under Theorem 3.4(i) and $\mathcal{H}_{c, A} \neq 0$, even when $\sigma(\mathcal{H}_{c, A})$ is an annulus or a disc.
   - **Formalization**:
     - Sharp repair: `Papers.arxiv_2307_03271.example_6_inhomogeneous_not_hasBoundedUniqueness` proves `¬ (H + K).HasBoundedUniqueness` without the non-annulus hypothesis.
     - Witness of redundancy: `Papers.arxiv_2307_03271.example_6_annulus_still_lacks_bounded_uniqueness` gives an explicit positive-definite operator whose spectrum is an annulus/disc (by Corollary 3.8) yet `H + K` still fails bounded uniqueness for every compact `K`.
