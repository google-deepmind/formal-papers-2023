# Formalization of `arXiv:2311.08906`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of D. I. Borisov, A. L. Piatnitski, and E. A. Zhizhina, *"Non-local convolution type operators with potential: essential and infinite discrete spectrum"* (`arXiv:2311.08906v1`).

## Formalization Notes

Source: D. I. Borisov, A. L. Piatnitski, E. A. Zhizhina, *"Non-local convolution type operators with potential: essential and infinite discrete spectrum"*, `arXiv:2311.08906v1` (`main.tex`).

### 1. Omitted eventual lower-sign condition in the `limsup` Remark (`main.tex:729-739`, `arXiv:2311.08906v1`)

- **Compiled claim (`main.tex:729-739`)**: The Remark in Section 4 states that in Theorem 3, condition (4.4) (`⟨V⟩(R) ≥ C R^{-γ}` for all `R ≥ q`) may be replaced with the weaker condition
  $$\limsup_{R \to \infty} \frac{\langle V \rangle(R)}{R^{-\gamma}} > 0$$
  without adding any lower-sign or control hypothesis on $V$ on intermediate scales.
- **Why the literal statement does not hold**: Although $\langle V \rangle(R_j) \ge \theta R_j^{-\gamma}$ along a sequence $R_j \to \infty$, the annular bump $\psi_{R_j}$ constructed in `main.tex:507-513` has support in $\{ \frac{1}{2} R_j < |x| < \frac{5}{2} R_j \}$, which strictly exceeds $G_{R_j} = \{ R_j \le |x| \le 2 R_j \}$. Without controlling negative values of $V$ outside $G_{R_j}$ (and even on subintervals of $G_{R_j}$ not constrained by $\langle V \rangle(R_j)$ alone), negative excursions of $V$ can overwhelm the positive contribution of $\langle V \rangle(R_j)$ in $(V \psi_{R_j}, \psi_{R_j})$.
- **Counterexample (`Papers.arxiv_2311_08906.remark_limsup_counterexample`)**: Formalized in `Papers/arxiv-2311.08906/DiscreteSpectrumCounterexample.lean` under standard Lean axioms on `EuclideanSpace ℝ (Fin 1)` (`d = 1`) with $a(x) = \frac{1}{2}\mathbf{1}_{[-1,1]}(x)$ and an oscillating bounded vanishing potential $V$ supported on $\bigcup_{k \ge 10} [2^{4k} - 2^k, 2^{4k} + 1]$, taking positive value $\frac{1}{32} \cdot 2^{-3k}$ on $[2^{4k}, 2^{4k} + 1]$ (giving $\langle V \rangle(2^{4k}) = \frac{1}{64} \cdot (2^{4k})^{-7/4}$) and compensating negative value $-2^{-4k}$ on $[2^{4k} - 2^k, 2^{4k})$. This pair satisfies all standing assumptions ((2.1), (2.2), (2.3), (2.4)), `μ₁ = a_max = 1 > 0`, `0 < V_max ≤ a_max`, `a_max = Re â(0)`, (4.3) with `α = 2`, and $0 < \limsup_{R \to \infty} \langle V \rangle(R) / R^{-7/4}$ (`γ = 7/4 < 2`), yet satisfies `(nonlocalOp a V u, u) ≤ ‖u‖²` for every $u \in L^2(\mathbb{R})$, so `realDiscreteSpectrum (nonlocalOp a V) ∩ Set.Ioc (muOne a V) (aMax a + vMax V) = ∅`.
- **Adjusted formulation (`Papers.arxiv_2311_08906.theorem_th_enforces_limsup`)**: Formalized in `Papers/arxiv-2311.08906/DiscreteSpectrum.lean`. Adding an eventual a.e. nonnegativity hypothesis `∃ R₀, ∀ᵐ x, R₀ ≤ ‖x‖ → 0 ≤ V x` (together with the general maximizer shift `ξ₀` from `main.tex:723-728`) suffices to guarantee infinitely many discrete eigenvalues in `(μ₁, a_max + V_max]` accumulating at `μ₁`.

### 2. Sign-unrestricted proofs of Theorem 3 and Theorem 4 (`main.tex:529`, (4.6), and `main.tex:763-766`, (4.14))

- In the proofs of Theorem 3 and Theorem 4, the intermediate estimates `main.tex:529` (restricting `(V ψ_R, ψ_R)` to $G_R$) and `main.tex:763-766` (lower-bounding the Gaussian integral against $V$ by $C_1 \langle V \rangle(R)$) implicitly omit negative contributions outside $G_R$ or at smaller radii. The statements of Theorem 3 and Theorem 4 themselves are true without any sign restriction on $V$: `Papers.arxiv_2311_08906.theorem_th_enforces` bypasses `main.tex:529` using the radial Fubini-averaged bump `shellAvgSchwartz`, and `Papers.arxiv_2311_08906.theorem_thm_heavy_tail` bypasses (4.14) via layer-cake integration over the smoothed average `ballVAvg`.

### 3. Redundant positivity and value hypotheses

- In `theorem_th_enforces`, `theorem_T2`, `theorem_thm_heavy_tail`, `theorem_T3`, `corollary_prob_density_R1`, `corollary_prob_density_R2`, and `theorem_th_enforces_limsup`, automatic consequences of `μ₁ = a_max` (or `μ₁ = V_max`) and the asymptotic lower bounds (such as `0 < a_max`, `0 < V_max`, `V_max ≤ a_max`, `a_max = Re â(0)`, or `V_max = V(0)`) are omitted from the explicit binders, yielding slightly stronger statements.

## Source & Attribution

- **Title**: *Non-local convolution type operators with potential: essential and infinite discrete spectrum*
- **Author(s)**: Denis Borisov, Andrey Piatnitski, Elena Zhizhina
- **Copyright**: Copyright © 2023 Denis Borisov, Andrey Piatnitski, Elena Zhizhina (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.08906v1 (`arXiv:2311.08906v1`); arXiv math.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations live in `namespace Papers.arxiv_2311_08906` on canonical `EuclideanSpace ℝ (Fin d)` and `Lp ℂ 2 volume` carriers, using `TauCeti` (Fourier scaling, modulation, Borel functional calculus) and `PaperLib` (essential minimax and multiplication essential range) APIs. Every theorem is proved with zero `sorry`s **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

All compiled definitions, theorems, corollaries, and mathematical remarks in `main.tex` are formalized:
- The `limsup` Remark at `main.tex:729-739` does not hold as stated without an eventual lower-sign condition on `V` (refuted by `Papers.arxiv_2311_08906.remark_limsup_counterexample` and repaired sharply by `Papers.arxiv_2311_08906.theorem_th_enforces_limsup`; see `## Formalization Notes`).
- Theorems `theorem_th_enforces`, `theorem_T2`, `theorem_thm_heavy_tail`, `theorem_T3`, and `theorem_T4` hold and are proved without any sign restriction on `V` (generalizing the paper's redundant automatic positivity/value assumptions).

## Module Map

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2311_08906/` | Public root export importing all nine paper submodules |
| `Papers/arxiv-2311.08906/Defs.lean` | Non-local operator `L u = a * u + V u`, self-adjointness, `aMin`/`aMax`, `vMin`/`vMax`, `muZero`/`muOne`, annuli `G_R`, `annulusAvg`, `heavyTailChar` |
| `Papers/arxiv-2311.08906/EssentialSpectrum.lean` | Weyl sequences, relative compactness of `V` on localized profiles, and Theorem 1 (`theorem_T1`) |
| `Papers/arxiv-2311.08906/DiscreteSpectrumTestFun.lean` | Annular Schwartz bumps (`annulusSchwartz`, sign-unrestricted `shellAvgSchwartz`), rescaled families `scaledTestLp`, radial Fubini identity |
| `Papers/arxiv-2311.08906/DiscreteSpectrumDyadic.lean` | Dyadic Fourier-ball estimates, weighted Cauchy–Schwarz off-diagonal decay, minimax accumulation bridge |
| `Papers/arxiv-2311.08906/DiscreteSpectrum.lean` | `theorem_th_enforces`, `theorem_T2`, probability-density corollaries (`corollary_prob_density_R1`, `corollary_prob_density_R2`), and sharp repaired `theorem_th_enforces_limsup` |
| `Papers/arxiv-2311.08906/DiscreteSpectrumCounterexample.lean` | Explicit `d = 1` counterexample `remark_limsup_counterexample` to the un-repaired `limsup` Remark (`main.tex:729-739`) |
| `Papers/arxiv-2311.08906/HeavyTail.lean` | `theorem_thm_heavy_tail` via smoothed averages `ballVAvg`, layer-cake integration, and Gaussian trial functions |
| `Papers/arxiv-2311.08906/HeavyTailAndDual.lean` | Dual Fourier-decay theorem `theorem_T3` when `μ₁ = V_max` |
| `Papers/arxiv-2311.08906/SpectralGaps.lean` | Vishik–Lusternik perturbation lemma, spectral gaps, largest eigenvalue above `aMax`, `theorem_T4`, `theorem_T4_of_infinite`, `remark_finite_eigenvalues_persist`, and `joint_nonvacuity_witness` |

## Results Mapping

| Source Reference (`main.tex`) | Lean Declaration (`Papers.arxiv_2311_08906.*`) |
|:--- |:--- |
| Operator (1.1) & §2 assumptions | `nonlocalOp`, `isSelfAdjoint_nonlocalOp`, `aMin`, `aMax`, `VanishesAtInfty`, `vMin`, `vMax`, `muZero`, `muOne` |
| Theorem 1 (`main.tex:321-331`) | `theorem_T1`, `realEssentialSpectrum_nonlocalOp`, `essentialSpectrum_nonlocalOp` |
| Theorem 2 (`main.tex:428-448`) | `theorem_T2` |
| Theorem 3 (`main.tex:463-490`) | `theorem_th_enforces` |
| Corollary ((4.10), (4.11), `main.tex:688-717`) | `corollary_prob_density_R1`, `corollary_prob_density_R2` |
| General `ξ₀` & `limsup` Remark (`main.tex:723-739`) | `remark_limsup_counterexample` (disproof), `theorem_th_enforces_limsup` (amended theorem) |
| Theorem 4 (`main.tex:749-756`) | `theorem_thm_heavy_tail` |
| Theorem 5 (`main.tex:835-849`) | `theorem_T3` |
| Theorem 6 (`main.tex:884-889`) & Vishik–Lusternik | `theorem_T4`, `theorem_T4_of_infinite`, `exists_largest_eigenvalue_gt_aMax`, `exists_mem_realSpectrum_dist_lt_of_norm_sub_smul_lt` |
| Finite-collection Remark (`main.tex:912-914`) | `remark_finite_eigenvalues_persist` |
| Joint non-vacuity sanity check (`d = 1`) | `joint_nonvacuity_witness` |
