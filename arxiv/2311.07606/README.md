# Formalization of `arXiv:2311.07606v1`: *Continuous Rankin Bound for Hilbert and Banach Spaces*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

K. Mahesh Krishna, *Continuous Rankin Bound for Hilbert and Banach Spaces*, `arXiv:2311.07606v1`
(`arXiv:2311.07606v1`, `RANKIN.tex`; DOI: `10.7153/mia-2025-28-20`).

---

### 1. Section 2, Theorem 2.2 (`RANKIN.tex`, lines 117 and 142–154): Finite Measure $\mu(\Omega) < \infty$ on Infinite-Dimensional Hilbert Spaces

#### Compiled source statement (`arXiv:2311.07606v1`)

At the beginning of Section 2 (`RANKIN.tex`, line 117), the paper sets the standing convention:

> In the paper, $\mathcal{H}$ denotes a real Hilbert space (need not be finite dimensional).

Theorem 2.2 (`\label{CRB}`, lines 142–151) states the continuous Rankin bound for an arbitrary
measure space $(\Omega, \mu)$ and normalized continuous Bessel family $\{\tau_\alpha\}_{\alpha \in
\Omega}$ in $\mathcal{H}$ with measurable diagonal $\Delta \subseteq \Omega \times \Omega$, without
assuming $\mu(\Omega) < \infty$. The first sentence of its proof (`RANKIN.tex`, line 153) writes:

> Since $\mu(\Omega) < \infty$ (see lemma 2.3 in [11]), $\chi_\Omega \in \mathcal{L}^2(\Omega)$ ...

(Note that in Section 3, Theorem 3.2 at line 231, the hypothesis `"Let (\Omega, \mu) be a finite
measure space"` is stated explicitly.)

#### Note

Lemma 2.3 of K. M. Krishna, *Continuous Welch bounds with applications*, *Commun. Korean Math. Soc.*
38(3):787–805, 2023 (`[11]`), establishes $\mu(\Omega) \le b \dim(\mathcal{H}) < \infty$
unconditionally on **any** measure space $(\Omega, \mu)$ for normalized continuous Bessel families
in a **finite-dimensional** Hilbert space $\mathcal{H}$ (summing the integrable functions
$\alpha \mapsto |\langle e_j, \tau_\alpha \rangle|^2$ over a finite orthonormal basis
$\{e_j\}_{j=1}^d$ shows that the constant function $1$ is $\mu$-integrable, forcing
$\mu(\Omega) < \infty$ and $\mu(\Omega) \le d b$).

When $\mathcal{H}$ is infinite-dimensional—as allowed by line 117—$\mu(\Omega) < \infty$ need not
hold. Take $\mathcal{H} = \ell^2(\mathbb{N}; \mathbb{R})$, $\Omega = \mathbb{N}$ with the discrete
$\sigma$-algebra and counting measure $\mu$, and $\tau_n = e_n$ (the $n$-th standard unit vector).
Then:
- $\{\tau_n\}_{n \in \mathbb{N}}$ is a normalized Parseval continuous frame ($a = b = 1$) and hence
  a normalized continuous Bessel family for $\ell^2(\mathbb{N}; \mathbb{R})$, since
  $\int_{\mathbb{N}} |\langle h, e_n \rangle|^2\,d\mu(n) = \sum_{n=0}^\infty |h_n|^2 = \|h\|^2$ and
  $\|e_n\| = 1$ for every $n \in \mathbb{N}$;
- the diagonal $\Delta = \{(n, n) : n \in \mathbb{N}\}$ is measurable in $\mathbb{N} \times
  \mathbb{N}$;
- however, $\mu(\mathbb{N}) = \infty$, $\chi_{\mathbb{N}} \notin \mathcal{L}^2(\mathbb{N}, \mu)$,
  and both $(\mu \times \mu)(\Delta) = \infty$ and
  $(\mu \times \mu)((\mathbb{N} \times \mathbb{N}) \setminus \Delta) = \infty$, leaving the quotient
  $-(\mu \times \mu)(\Delta) / (\mu \times \mu)((\Omega \times \Omega) \setminus \Delta)$ in
  Equations (1) and (4)–(5) of indeterminate form $-\infty / \infty$.

#### Counterexample and amended statements

- **Counterexample (`Papers/arxiv_2311_07606/HilbertRankinBound.lean`)**:
  - `Papers.arxiv_2311_07606.counterexample_infinite_measure_count_lp2` proves on
    `H = lp (fun _ : ℕ ↦ ℝ) 2`, `μ = (Measure.count : Measure ℕ)`, and
    `τ n = lp.single 2 n 1` that `SigmaFinite μ`, `IsContinuousFrameWithBounds ℝ μ τ 1 1`,
    `IsNormalizedContinuousBessel ℝ μ τ`, `¬ FiniteDimensional ℝ H`, and
    `MeasurableSet (Set.diagonal ℕ)` all hold, while `μ Set.univ = ∞`,
    `¬ MemLp (Set.univ.indicator fun _ : ℕ ↦ (1 : ℝ)) 2 μ`,
    `(μ.prod μ) (Set.diagonal ℕ) = ∞`, and
    `(μ.prod μ) ((Set.univ ×ˢ Set.univ) \ Set.diagonal ℕ) = ∞`.
- **Amended statements (`Papers/arxiv_2311_07606/HilbertRankinBound.lean`)**:
  - `Papers.arxiv_2311_07606.measure_univ_lt_top_of_finiteDimensional` and
    `Papers.arxiv_2311_07606.measureReal_univ_le_finrank_mul_bound` prove Lemma 2.3 of `[11]`
    (`μ Set.univ < ∞` and `μ.real Set.univ ≤ finrank 𝕜 H * b`) unconditionally for any measure
    space `(Ω, μ)` whenever `[FiniteDimensional 𝕜 H]`.
  - `Papers.arxiv_2311_07606.continuous_rankin_bound_inner` and
    `Papers.arxiv_2311_07606.continuous_rankin_bound_dist_sq` prove Theorem 2.2 on arbitrary
    (possibly infinite-dimensional and non-separable) real Hilbert spaces under `[IsFiniteMeasure μ]`
    (matching Theorem 3.2) and positive off-diagonal product measure.
  - `Papers.arxiv_2311_07606.continuous_rankin_bound_inner_of_finiteDimensional` and
    `Papers.arxiv_2311_07606.continuous_rankin_bound_dist_sq_of_finiteDimensional` deduce
    `[IsFiniteMeasure μ]` automatically for any measure space `(Ω, μ)` when
    `[FiniteDimensional ℝ H]`.

---

### 2. Section 2, Theorem 2.2 (`RANKIN.tex`, lines 142–166) and Section 3, Theorem 3.2 (`RANKIN.tex`, lines 230–255): Positivity of Off-Diagonal Product Measure $(\mu \times \mu)((\Omega \times \Omega) \setminus \Delta) > 0$

#### Compiled source statements (`arXiv:2311.07606v1`)

In the proofs of Theorem 2.2 (`RANKIN.tex`, line 165) and Theorem 3.2 (`RANKIN.tex`, line 254), the
paper establishes the product-measure inequalities

$$0 \le (\mu \times \mu)(\Delta) + \left(\sup_{\alpha \neq \beta} \langle \tau_\alpha, \tau_\beta \rangle\right) (\mu \times \mu)((\Omega \times \Omega) \setminus \Delta)$$

and

$$0 \le (\mu \times \mu)(\Delta) + \left(\sup_{\alpha \neq \beta} f_\alpha(\tau_\beta)\right) (\mu \times \mu)((\Omega \times \Omega) \setminus \Delta),$$

and then divides both inequalities by $(\mu \times \mu)((\Omega \times \Omega) \setminus \Delta)$ to
state Equations (1), (4), (5), and the conclusion of Theorem 3.2 without requiring
$(\mu \times \mu)((\Omega \times \Omega) \setminus \Delta) > 0$.

#### Note

Even when $\Omega$ has at least two distinct points (so the off-diagonal domain $\{(\alpha, \beta)
\in \Omega \times \Omega: \alpha \neq \beta\}$ is nonempty) and $(\Omega, \mu)$ is a probability
measure space, the off-diagonal product measure $(\mu \times \mu)((\Omega \times \Omega) \setminus
\Delta)$ can equal $0$. Specifically, let $\Omega = \{\mathrm{false}, \mathrm{true}\}$ equipped with
the Dirac probability measure $\mu = \delta_{\mathrm{false}}$:
- $\mu(\Omega) = 1 < \infty$ (`IsProbabilityMeasure μ`), $\Delta$ is measurable in $\Omega \times
  \Omega$, and $\mathrm{false} \neq \mathrm{true}$;
- in $\mathcal{H} = \ell^2(\mathbb{N}; \mathbb{R})$ with $\tau_{\mathrm{false}} = e_0$ and
  $\tau_{\mathrm{true}} = -e_0$ (or in $\mathbb{R}^1$ where $\tau$ is a normalized Parseval
  continuous frame with $a = b = 1$), $\{\tau_\alpha\}_{\alpha \in \Omega}$ is a normalized
  continuous Bessel family with $\sup_{\alpha \neq \beta} \langle \tau_\alpha, \tau_\beta \rangle =
  -1$ and $\inf_{\alpha \neq \beta} \|\tau_\alpha - \tau_\beta\|^2 = 4$;
- in $\mathcal{X} = \ell^1(\mathbb{N}; \mathbb{R})$ at $p = 1$ with $\tau_{\mathrm{false}} = e_0$,
  $\tau_{\mathrm{true}} = -e_0$, $f_{\mathrm{false}} = e_0^*$, and $f_{\mathrm{true}} = -e_0^*$,
  $(f, \tau)$ is a continuous $1$-Bessel family satisfying $f_\alpha(\tau_\alpha) = 1$,
  $\|f_\alpha\| \le 1$, $\|\tau_\alpha\| \le 1$, and $\theta_f \theta_\tau \chi_\Omega \ge 0$ in
  $L^1(\Omega, \mu)$ (and pointwise everywhere on $(\Omega, 0)$), with $\sup_{\alpha \neq \beta}
  f_\alpha(\tau_\beta) = -1$;
- yet $\mu \times \mu = \delta_{(\mathrm{false}, \mathrm{false})}$, so $(\mu \times \mu)(\Delta) =
  1$ and $(\mu \times \mu)((\Omega \times \Omega) \setminus \Delta) = 0$, making the denominator in
  Equations (1), (4), (5), and Theorem 3.2 vanish while the cleared-denominator inequalities
  $0 \le 1 + (-1) \cdot 0$ remain valid.

#### Counterexamples and amended statements

- **Counterexamples**:
  - `Papers.arxiv_2311_07606.counterexample_zero_offDiag_measure_hilbert` and
    `Papers.arxiv_2311_07606.counterexample_zero_offDiag_measure_parseval`
    (`Papers/arxiv_2311_07606/HilbertRankinBound.lean`).
  - `Papers.arxiv_2311_07606.counterexample_zero_offDiag_measure_banach` and
    `Papers.arxiv_2311_07606.counterexample_zero_offDiag_measure_banach_zero_measure`
    (`Papers/arxiv_2311_07606/BanachRankinBound.lean`).
- **Amended statements**:
  - `Papers.arxiv_2311_07606.continuous_rankin_bound_mul` (`HilbertRankinBound.lean`) and
    `Papers.arxiv_2311_07606.functional_continuous_rankin_bound_mul` (`BanachRankinBound.lean`)
    prove the cleared-denominator inequalities unconditionally for every finite measure $\mu$.
  - `Papers.arxiv_2311_07606.continuous_rankin_bound_inner`,
    `Papers.arxiv_2311_07606.continuous_rankin_bound_dist_sq` (`HilbertRankinBound.lean`), and
    `Papers.arxiv_2311_07606.functional_continuous_rankin_bound` (`BanachRankinBound.lean`) prove
    the divided bounds under the sharp positivity hypothesis
    `0 < (μ.prod μ) ((Set.univ ×ˢ Set.univ) \ Set.diagonal Ω)`.

## Source & Attribution

- **Title**: *Continuous Rankin Bound for Hilbert and Banach Spaces*
- **Author(s)**: K. Mahesh Krishna
- **Copyright**: Copyright © 2023 K. Mahesh Krishna (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.07606 (`arXiv:2311.07606v1`, `arXiv:2311.07606v1`, submitted 2023-11-11); DOI: https://doi.org/10.7153/mia-2025-28-20; *Mathematical Inequalities and Applications*, Volume 28, Number 2 (2025), 299–306
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2311_07606/` and `Papers/arxiv_2311_07606/*.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Foundations

This directory formalizes the mathematical definitions, theorems, corollaries, and optimization formulations of `arXiv:2311.07606v1` (`arXiv:2311.07606v1`) in Lean 4 (`v4.36.0`, `module` system) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero `megatheorem` axioms, and zero open-conjecture hypotheses. All paper declarations reside in `namespace Papers.arxiv_2311_07606`:

- **Section 1 — Classical Finite Rankin Bound (`HilbertRankinBound.lean`)**:
  - Mutual coherence $\max_{j \neq k} \langle \tau_j, \tau_k \rangle \ge -1/(n - 1)$ and minimum squared distance $\min_{j \neq k} \|\tau_j - \tau_k\|^2 \le 2n/(n - 1)$ for $n \ge 2$ unit vectors in $\mathbb{R}^d$ (`EuclideanSpace ℝ (Fin d)`) and in arbitrary real inner product spaces (`rankin_bound_fin_sup'`, `rankin_bound_fin_inf'`, `rankin_bound_inner`, `rankin_bound_dist_sq`, `rankin_bound_fintype_inner`, `rankin_bound_fintype_dist_sq`).
- **Section 2 — Continuous Frames, Pettis Operators & Continuous Rankin Bound (`HilbertRankinBound.lean`)**:
  - Continuous frames, continuous Bessel families, and normalized continuous Bessel families on arbitrary measure spaces $(\Omega, \mu)$ and Hilbert spaces (`IsContinuousFrameWithBounds`, `IsContinuousFrame`, `IsContinuousBesselWithBound`, `IsContinuousBessel`, `IsNormalizedContinuousBessel`), together with bounded analysis, adjoint synthesis, and frame operators (`hilbertAnalysisCLM`, `hilbertSynthesisCLM`, `hilbertFrameCLM`) and their Pettis integral representations (`hilbertSynthesisCLM_eq_pettisExpectation`, `hilbertFrameCLM_eq_pettisExpectation`).
  - Unconditional measure finiteness $\mu(\Omega) \le b \dim(\mathcal{H}) < \infty$ on any measure space $(\Omega, \mu)$ when $\dim(\mathcal{H}) < \infty$ (`measure_univ_lt_top_of_finiteDimensional`, `measureReal_univ_le_finrank_mul_bound`).
  - Cleared-denominator (`continuous_rankin_bound_mul`) and divided (`continuous_rankin_bound_inner`, `continuous_rankin_bound_dist_sq`) continuous Rankin bounds for arbitrary (including infinite-dimensional and non-separable) real Hilbert spaces on finite measure spaces, unconditional finite-dimensional bounds on any measure space $(\Omega, \mu)$ when $\dim(\mathcal{H}) < \infty$ (`continuous_rankin_bound_inner_of_finiteDimensional`, `continuous_rankin_bound_dist_sq_of_finiteDimensional`), plus recovery of the classical finite Rankin bound via counting measure on `Fin n` (`rankin_bound_inner_via_continuous`, `rankin_bound_dist_sq_via_continuous`).
  - Continuous Grassmannian coherence/separation optimization functionals $\mathcal{M}(\tau)$ and $\mathcal{N}(\tau)$, exact equivalence between minimizing $\mathcal{M}$ and maximizing $\mathcal{N}$ (`isOptimalContinuousRankinFamily_iff_isMaxSeparation`), and concrete infinite-dimensional witnesses on $\ell^2(\mathbb{N})$ and $\ell^2(\mathbb{R})$ (`exists_isOptimalContinuousRankinFamily_fin_two_lp2`, `exists_isOptimalContinuousRankinFamily_Icc_lp2_real`, `witness_continuous_rankin_bound_lp2_mixed`).
- **Section 3 — Functional Continuous Rankin Bound for Banach Spaces (`BanachRankinBound.lean`)**:
  - Continuous $p$-Bessel families ($1 \le p < \infty$) for real Banach spaces $\mathcal{X}$ and strong duals $\mathcal{X}^*$ (`IsContinuousPBessel`), bounded analysis and Pettis-integral synthesis operators (`banachAnalysisCLM`, `banachSynthesisCLM`, `banachFrameCLM`), sequential closed-graph automatic continuity (`isContinuousPBessel_of_memLp_and_hasPettisExpectation`), Bochner constructor (`IsContinuousPBessel.of_bounded_aestronglyMeasurable`), and unconditional Hilbert-to-Banach bridge at $p = 2$ (`IsContinuousPBessel.of_hilbertContinuousBessel`).
  - Cleared-denominator (`functional_continuous_rankin_bound_mul`, `functional_continuous_rankin_bound_mul_of_integral_nonneg`) and divided (`functional_continuous_rankin_bound`, `functional_continuous_rankin_bound_of_integral_nonneg`) functional continuous Rankin bounds, discrete Banach Rankin bound for $n \ge 2$ (`finite_banach_rankin_bound`, `finite_banach_rankin_bound_sSup`, `finite_banach_rankin_bound_unbounded`), and non-Hilbert polyhedral and continuum witnesses on $\ell^1(\mathbb{N})$ (`sharp_finite_banach_rankin_l1_three`, `exists_sum_nonneg_not_analysis_nonneg_l1`, `exists_continuous_banach_rankin_witness_Icc_l1`).

See `## Formalization Notes` for two statement discrepancies in `arXiv:2311.07606v1` (the finite-measure hypothesis on infinite-dimensional Hilbert spaces in Theorem 2.2, and positivity of the off-diagonal product measure $(\mu \times \mu)((\Omega \times \Omega) \setminus \Delta) > 0$ when dividing the product-measure inequalities in Theorems 2.2 and 3.2), accompanied by counterexamples and sharp amended theorems.

## Module Mapping

| Source Section (`RANKIN.tex`) | Mathematical Content | Lean Module |
|:--- |:--- |:--- |
| §1 Introduction (Theorem 1.1 `\label{RB}`, Eqs. `\label{RB1}`) & §2 Continuous Rankin bound (Definition 2.1, Theorem 2.2 `\label{CRB}`, Eqs. `\label{CD0}`, Corollary 2.3, Question 2.4 `\label{CRP}`) | Classical finite Rankin bound, continuous frames & Bessel families, Pettis synthesis & frame operators, finite-dimensional measure finiteness, continuous Hilbert Rankin bounds, discrete reduction, coherence/separation Grassmannian duality & $\ell^2$ witnesses | [`HilbertRankinBound.lean`](Papers/arxiv_2311_07606/HilbertRankinBound.lean) |
| §3 Continuous Rankin bound for Banach spaces (Definition 3.1, Theorem 3.2, Corollary 3.3) | Continuous $p$-Bessel families on Banach spaces, Pettis synthesis & closed-graph automatic continuity, functional continuous Rankin bounds, finite Banach Rankin bound & $\ell^1(\mathbb{N})$ witnesses | [`BanachRankinBound.lean`](Papers/arxiv_2311_07606/BanachRankinBound.lean) |
| Umbrella re-export | Re-exports both modules under `namespace Papers.arxiv_2311_07606` | [`Papers/arxiv_2311_07606/`](Papers/arxiv_2311_07606/) |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2311_07606'
lake exe axioms --module 'Papers.arxiv_2311_07606'
```
