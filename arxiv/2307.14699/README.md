# Korenblum's Principle for Bergman Spaces with Radial Weights (`arXiv:2307.14699`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of:

> Iason Efraimidis, Adrián Llinares, and Dragan Vukotić,
> *Korenblum's principle for Bergman spaces with radial weights*,
> *Comput. Methods Funct. Theory* **25** (2025), no. 1, 239–250 (`arXiv:2307.14699`).

Anchored to `main.tex` (compiled body lines 62–478; no `arxiv_metadata.json` version pin is present in `arXiv:2307.14699`).

## Source & Attribution

- **Title**: *Korenblum's principle for Bergman spaces with radial weights*
- **Author(s)**: Iason Efraimidis, Adrián Llinares, Dragan Vukotić
- **Copyright**: Copyright © 2024 Iason Efraimidis, Adrián Llinares, Dragan Vukotić (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.14699 (`arXiv:2307.14699v2`); DOI: https://doi.org/10.1007/s40315-024-00543-6; Comput. Methods Funct. Theory 25 (2025), no. 1, 239-250
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Verification Scope

- **Coverage**: Every formalizable definition, proposition, theorem, intermediate estimate, and example in the compiled paper is formalized faithfully over holomorphic functions on `Metric.ball (0 : ℂ) 1`, normalized area measure `Complex.diskAreaMeasure`, radial means `Complex.DiskHardySpace.radialMean`, and classical Bergman spaces `Complex.DiskBergmanSpace`.
- **Proof repair (`main.tex` lines 292–299)**: In the proof of the domination theorem for $1 \le p < \infty$, `main.tex` bounds the annulus oscillation quotient $\gamma(\rho)$ on $c < \rho < 1$ ($0 < c < 1/4$) by Schuster's truncated 5-factor product $H(\rho, c) = F(\rho, c)/\sqrt{1 - F(\rho, c)^2}$. As documented in [Formalization Notes](#formalization-notes), $F(\rho, c) > 1$ near $\rho = 1$ for every $c \in (0, 1)$, so $H(\rho, c)$ becomes non-real there. This formalization includes Lean counterexamples showing the failure of the $H(\rho, c)$ bound and proves  unconditionally using the globally valid universal-covering Schwarz–Pick bound `Papers.arxiv_2307_14699.annulusUnivBound`.

## Section-to-Module Map

| Source section / label (`main.tex`) | Mathematical content | Lean module & main declarations |
| :--- | :--- | :--- |
|  (lines 124–140) | Hardy radial means $M_p(r; f)$ and unweighted Bergman spaces $A^p$ | [`WeightedBergman.lean`](Papers/arxiv_2307_14699/WeightedBergman.lean): `Papers.arxiv_2307_14699.radialMean_eq_circleAverage`, `Papers.arxiv_2307_14699.WeightedBergmanSpace.equivDiskBergmanSpace`, `Papers.arxiv_2307_14699.WeightedBergmanSpace.weightedBergmanNorm_eq_diskBergmanSpace_norm` |
|  (lines 143–156) | Weights, integrability of constants, weighted Bergman spaces $A^p_w$, Korenblum principle & radius $c(p)$ | [`WeightedBergman.lean`](Papers/arxiv_2307_14699/WeightedBergman.lean): `Papers.arxiv_2307_14699.IsWeight`, `Papers.arxiv_2307_14699.IsIntegrableWeight`, `Papers.arxiv_2307_14699.WeightedBergmanSpace`, `Papers.arxiv_2307_14699.WeightedBergmanSpace.const_mem_iff_integrable`, `Papers.arxiv_2307_14699.IsAdmissibleRadius`, `Papers.arxiv_2307_14699.HoldsKorenblumPrinciple`, `Papers.arxiv_2307_14699.korenblumRadius`, `Papers.arxiv_2307_14699.isInterval_admissibleRadii` |
| ,  (lines 158–184) | Strict upper bound $c(p) < 1$ for nontrivial $A^p_w$ (without assuming integrability of $w$) | [`RadiusUpperBound.lean`](Papers/arxiv_2307_14699/RadiusUpperBound.lean): `Papers.arxiv_2307_14699.korenblumRadius_lt_one`, `Papers.arxiv_2307_14699.nonIntegrableSingularWeight`, `Papers.arxiv_2307_14699.not_integrable_nonIntegrableSingularWeight`, `Papers.arxiv_2307_14699.nontrivial_weightedBergmanSpace_nonIntegrableSingularWeight` |
|  (lines 187–199) | Radial weights, containment of $H^\infty$, positivity on $(0, 1)$, polar formula for $\|f\|_{p,w}^p$ | [`WeightedBergman.lean`](Papers/arxiv_2307_14699/WeightedBergman.lean): `Papers.arxiv_2307_14699.IsRadialWeight`, `Papers.arxiv_2307_14699.WeightedBergmanSpace.ofBounded`, `Papers.arxiv_2307_14699.IsRadialWeight.integral_eq_polar`, `Papers.arxiv_2307_14699.IsRadialWeight.set_pos_measure_Ioo`, `Papers.arxiv_2307_14699.WeightedBergmanSpace.weightedBergmanNorm_rpow_eq_polar` |
|  lines 292–303 | Universal-covering annulus oscillation bound & counterexamples for truncated $F(\rho, c), H(\rho, c)$ | [`AnnulusUniversalBound.lean`](Papers/arxiv_2307_14699/AnnulusUniversalBound.lean): `Papers.arxiv_2307_14699.annulusUnivBound`, `Papers.arxiv_2307_14699.annulusUnivBound_pos`, `Papers.arxiv_2307_14699.continuousOn_annulusUnivBound`, `Papers.arxiv_2307_14699.tendsto_annulusUnivBound_zero`, `Papers.arxiv_2307_14699.annulus_oscillation_le_annulusUnivBound`, `Papers.arxiv_2307_14699.one_lt_schusterF_at_one`, `Papers.arxiv_2307_14699.schusterH_counterexample_id` |
| ,  (lines 207–312, , , ) | Korenblum domination principle for $1 \le p < \infty$ and arbitrary radial weights $w$ | [`LargeExpDomination.lean`](Papers/arxiv_2307_14699/LargeExpDomination.lean): `Papers.arxiv_2307_14699.elem_rpow_double_ineq`, `Papers.arxiv_2307_14699.korenblum_annulus_integral_ineq`, `Papers.arxiv_2307_14699.exists_radius_integral_le_annulusUnivBound`, `Papers.arxiv_2307_14699.holdsKorenblumPrinciple_of_one_le`, `Papers.arxiv_2307_14699.korenblumRadius_pos_and_lt_one_of_one_le` |
| ,  (lines 321–395) | Failure of Korenblum's principle for $0 < p < 1$ when $\liminf_{r \to 0^+} w(r) > 0$ | [`SmallExpCounterexample.lean`](Papers/arxiv_2307_14699/SmallExpCounterexample.lean): `Papers.arxiv_2307_14699.not_holdsKorenblumPrinciple_of_lt_one` |
|  (lines 399–414) | Annular indicator weight $\mathbf{1}_{[R, 1)}(|z|)$ satisfying Korenblum's principle for all $p > 0$ | [`SmallExpCounterexample.lean`](Papers/arxiv_2307_14699/SmallExpCounterexample.lean): `Papers.arxiv_2307_14699.indicatorRadialWeight`, `Papers.arxiv_2307_14699.isRadialWeight_indicatorRadialWeight`, `Papers.arxiv_2307_14699.liminf_indicatorRadialWeight_eq_zero`, `Papers.arxiv_2307_14699.isAdmissibleRadius_indicatorRadialWeight`, `Papers.arxiv_2307_14699.holdsKorenblumPrinciple_indicatorRadialWeight` |
| Umbrella export | Re-exports all modules of the formalization | [`Papers/arxiv_2307_14699/`](Papers/arxiv_2307_14699/) |

## Concrete Verification Witnesses

- **Non-integrable weight with nontrivial Bergman space**: `Papers.arxiv_2307_14699.nonIntegrableSingularWeight` ($z \mapsto \|z\|^{-2}$) satisfies `IsWeight`, fails `Integrable _ Complex.diskAreaMeasure`, and gives a nontrivial `WeightedBergmanSpace p` for every $p > 0$ (`RadiusUpperBound.lean`).
- **Unweighted Bergman space ($p = 1$, $w = 1$)**: `Papers.arxiv_2307_14699.korenblumRadius_one_bounds` establishes $0 < c(1) < 1$; `Papers.arxiv_2307_14699.schusterH_counterexample_bergman` exhibits $f(z) = 1$ and $g(z) = 25 z^2$ in `WeightedBergmanSpace 1 (fun _ ↦ 1)` where $1 - F(999/1000, 1/5)^2 < 0$ (making $H(999/1000, 1/5)$ non-real) while the annulus oscillation quotient is strictly positive (`LargeExpDomination.lean`).
- **Standard non-constant radial weight ($w(z) = 1 - \|z\|^2$)**: `Papers.arxiv_2307_14699.korenblumRadius_one_sub_norm_sq_bounds` proves $0 < c(2) < 1$, and `Papers.arxiv_2307_14699.not_holdsKorenblumPrinciple_one_half_one_sub_norm_sq` proves failure for $p = 1/2$ (`LargeExpDomination.lean`).

## Building and Checking

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2307_14699'
```

## Formalization Notes

This document records one statement discrepancy encountered when formalizing the compiled source `main.tex` (`arXiv:2307.14699`, lines 62–478; no `arxiv_metadata.json` version pin is present in the source directory).

### 1. Truncated Annulus Bound $H(\rho, c)$ in the Proof of 

- **Compiled source location**: `main.tex` (`arXiv:2307.14699`), Subsection , lines 292–299.
- **Discrepancy**: In the proof of the $p \ge 1$ domination theorem, `main.tex` defines for $0 < c < 1/4$ and $c < \rho < 1$:
  $$F(\rho, c) = \frac{2c}{\rho} \left(1 + \frac{\rho^2}{c}\right) \cdot \frac{1 - c^{12}}{1 - c^{10}} \cdot \prod_{n=1}^{5} \frac{(1 + \rho^2 c^{2n-1}) (1 + \rho^{-2} c^{2n+1}) (1 + c^{2n})^2}{(1 + \rho^2 c^{2n-2}) (1 + \rho^{-2} c^{2n}) (1 + c^{2n-1})^2}$$
  and states that $\gamma(\rho) \le F(\rho, c) / \sqrt{1 - F(\rho, c)^2} = H(\rho, c)$ for all holomorphic maps $\omega = f/g : \{c < |z| < 1\} \to \mathbb{D}$.
  Although for each fixed $\rho \in (0, 1)$ one indeed has $\lim_{c \to 0^+} F(\rho, c) = 2\rho / (1 + \rho^2)$ and $\lim_{c \to 0^+} H(\rho, c) = 2\rho / (1 - \rho^2)$, the finite product at $\rho = 1$ telescopes to
  $$F(1, c) = \frac{1 - c^{12}}{1 - c^{10}} (1 + c^{10})(1 + c^{11}) > 1$$
  for every $c \in (0, 1)$. By continuity in $\rho$ at $\rho = 1$, for every $c \in (0, 1)$ there exists an open left neighborhood of $1$ inside $(c, 1)$ on which $F(\rho, c) > 1$ (for instance, $F(999/1000, 1/5) > 1$). At such points $1 - F(\rho, c)^2 < 0$, so $\sqrt{1 - F(\rho, c)^2}$ is not a real quantity and $H(\rho, c)$ fails to exist as a real upper bound for $\gamma(\rho)$.
- **Lean counterexamples**:
  - `Papers.arxiv_2307_14699.one_lt_schusterF_at_one` and `Papers.arxiv_2307_14699.exists_lt_one_lt_schusterF` ([`AnnulusUniversalBound.lean`](Papers/arxiv_2307_14699/AnnulusUniversalBound.lean)): prove $1 < \text{schusterF } 1 c$ and existence of $\rho \in (c, 1)$ with $1 < \text{schusterF } \rho c$ for every $c \in (0, 1)$.
  - `Papers.arxiv_2307_14699.one_lt_schusterF_counterexample` and `Papers.arxiv_2307_14699.schusterH_counterexample_id` ([`AnnulusUniversalBound.lean`](Papers/arxiv_2307_14699/AnnulusUniversalBound.lean)): evaluate $1 < \text{schusterF } (999/1000) (1/5)$ (so $1 - \text{schusterF } (999/1000) (1/5)^2 < 0$) and show that $\omega = \mathrm{id}$ on `Metric.ball (0 : ℂ) 1 \ Metric.closedBall 0 (1 / 5)` has strictly positive oscillation quotient.
  - `Papers.arxiv_2307_14699.schusterH_counterexample_bergman` ([`LargeExpDomination.lean`](Papers/arxiv_2307_14699/LargeExpDomination.lean)): exhibits genuine unweighted Bergman functions $f(z) = 1$ and $g(z) = 25 z^2$ in `WeightedBergmanSpace 1 (fun _ ↦ 1)` satisfying every standing and local hypothesis of the proof ($0 < 1/5 < 1/4$, $|f(z)| \le |g(z)|$ on $1/5 \le |z| < 1$, $\int_{|z| < 1/5} (|f| - |g|) \, dA > 0$, $g \ne 0$ on $|z| = 999/1000$, and $\zeta_\rho = 999/1000$ maximizing $|f/g|$ on $|z| = 999/1000$), while $1 < \text{schusterF } (999/1000) (1/5)$ ($1 - \text{schusterF } (999/1000) (1/5)^2 < 0$) and the oscillation quotient at $z_1 = (999/1000) i$ is strictly positive.
- **Repaired formalization**: The main theorem  holds without modification. In the formalization, $H(\rho, c)$ is replaced by the globally valid universal-covering Schwarz–Pick bound
  $$\mathrm{annulusUnivBound}(\rho, c) = \frac{\sinh\!\left(\frac{\pi^2}{2 \log c^{-1}}\right)}{\sin\!\left(\frac{\pi \log(\rho / c)}{\log c^{-1}}\right)}$$
  ([`AnnulusUniversalBound.lean`](Papers/arxiv_2307_14699/AnnulusUniversalBound.lean): `Papers.arxiv_2307_14699.annulusUnivBound`, `Papers.arxiv_2307_14699.annulusUnivBound_pos`, `Papers.arxiv_2307_14699.continuousOn_annulusUnivBound`, `Papers.arxiv_2307_14699.tendsto_annulusUnivBound_zero`, `Papers.arxiv_2307_14699.annulus_oscillation_le_annulusUnivBound`), which holds globally for all $0 < c < \rho < 1$, converges to $\pi / (2 \log \rho^{-1})$ as $c \to 0^+$, and completes the Fatou-lemma proof of `Papers.arxiv_2307_14699.exists_radius_integral_le_annulusUnivBound` and `Papers.arxiv_2307_14699.holdsKorenblumPrinciple_of_one_le` ([`LargeExpDomination.lean`](Papers/arxiv_2307_14699/LargeExpDomination.lean)).
