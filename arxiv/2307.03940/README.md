# Uncovering the limits of uniqueness in sampled Gabor phase retrieval: A dense set of counterexamples in $L^2(\mathbb{R})$ (`arXiv:2307.03940v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Overview

This directory formalizes in Lean 4 all definitions, constructions, intermediate calculations, theorems, lemmas, remarks, and explicit mathematical examples from:

- **Paper**: Rima Alaifari, Francesca Bartolucci, Matthias Wellershoff, *"Uncovering the limits of uniqueness in sampled Gabor phase retrieval: A dense set of counterexamples in $L^2(\mathbb{R})$"*, `arXiv:2307.03940v1` (`DOI: 10.1109/SampTA59647.2023.10301382`).

All formalized results in `Papers.arxiv_2307_03940` and its supporting prerequisite module `PaperLib.Analysis.Complex.IyerPfluger` are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

- [`Papers/arxiv_2307_03940/`](Papers/arxiv_2307_03940/) — Top-level export importing all paper submodules.
- [`Papers/arxiv_2307_03940/Defs.lean`](Papers/arxiv_2307_03940/Defs.lean) — Sections 1–2: Gabor transform (`gaborTransform`), $\pi$-scaled Bargmann transform (`bargmannTransform`), Bargmann–Gabor identity (`gabor_bargmann_relation`, `norm_gaborTransform_eq_norm_bargmannTransform`), global phase equivalence (`PhaseEquiv`), set of counterexamples $\mathfrak{C}(\Lambda)$ (`counterexampleSet`), planar rotations (`rotMatrix`, `rot2D`), signal translations (`translateSignal`), normalized Gaussian $\varphi$ (`normalizedGaussian`), sets of equidistant parallel lines (`parallelLinesSet`, `IsEquidistantParallelLines`), and planar lattices (`quadraticLattice`, `IsLattice2D`, `IsLattice2D.subset_parallelLines`).
- [`Papers/arxiv_2307_03940/Density.lean`](Papers/arxiv_2307_03940/Density.lean) — Section 3: preliminary counterexamples $h^\pm$ and time-shifted Bargmann transforms (`prelimCounterexampleSignal`, `bargmannTransform_translateSignal`, `bargmannTransform_prelimCounterexampleSignal`, `bargmannTransform_translateSignal_prelimCounterexampleSignal`), horizontal and rotated Fock multipliers $H^\pm_\delta$ (`fockMultiplier`, `rotatedFockMultiplier`, `norm_rotatedFockMultiplier_eq_on_parallelLinesSet`), polynomial $L^2$ membership and density in $\mathcal{F}^2(\mathbb{C})$ (`memLp_poly_gaussianPlanarMeasure`, `exists_nonzero_poly_dist_lt`, `polyFockPerturb`, `polyPerturbedSignal`), and density of $\mathfrak{C}(\Lambda)$ for horizontal lines, equidistant parallel lines, and planar lattices (`dense_counterexampleSet_horizontalLines`, `exists_counterexample_perturb_of_memLp`, `dense_counterexampleSet_parallelLines`, `dense_counterexampleSet_lattice`, `dense_counterexampleSet`).
- [`Papers/arxiv_2307_03940/HermiteExample.lean`](Papers/arxiv_2307_03940/HermiteExample.lean) — Section 3 (Hermite counterexample family): $L^2$-normalized Hermite functions $H_n$ (`hermiteSignal`, `bargmannTransform_hermiteSignal`, `coeFn_hermiteSignal`, `gaborTransform_hermiteSignal`), perturbed Hermite counterexamples $g^+_\delta$ (`hermitePerturbedSignal`, `hermitePerturbedSignal_mem_counterexampleSet`, `gaborTransform_hermitePerturbedSignal`), and the concrete $(n, a, \delta) = (5, 1/4, \frac{1}{50}\exp(-10\pi))$ instance (`hermiteFivePerturbed_mem_counterexampleSet`).
- [`Papers/arxiv_2307_03940/GaussianUniqueness.lean`](Papers/arxiv_2307_03940/GaussianUniqueness.lean) — Section 4: Bargmann transform of the normalized Gaussian (`bargmannTransform_normalizedGaussian`), Iyer–Pfluger uniqueness theorem (`iyerPfluger_uniqueness`), Bargmann–Fock unimodular constancy on $a\mathbb{Z} + \mathrm{i}a\mathbb{Z}$ for $0 < a < 1$ (`bargmannFock_const_of_norm_eq_one_on_quadraticLattice`), uniqueness for the normalized Gaussian on $a\mathbb{Z}^2$ (`gabor_gaussian_uniqueness`), and properness of $\mathfrak{C}(a\mathbb{Z}^2)$ in $L^2(\mathbb{R})$ (`normalizedGaussian_not_mem_counterexampleSet_quadraticLattice`, `counterexampleSet_quadraticLattice_ne_univ`, `dense_and_ne_univ_counterexampleSet_quadraticLattice`).
- [`PaperLib/Analysis/Complex/IyerPfluger.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Complex/IyerPfluger.lean) — Reusable complex-analytic prerequisite proving the classical Iyer–Pfluger uniqueness theorem on $\mathbb{Z} + \mathrm{i}\mathbb{Z}$ (`Complex.isConst_of_limsup_log_maxModulus_div_sq_lt_pi_div_two`, `Complex.isConst_of_norm_le_mul_exp_sq_of_bounded_gaussianInt`) together with non-vacuity and sharpness witnesses at quadratic exponential growth rate $\pi / 2$.

## Paper-to-Lean Correspondence

| Paper Item | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| **Definition 1.1** (Counterexample set $\mathfrak{C}(\Lambda)$) | `counterexampleSet`, `mem_counterexampleSet_iff`, `counterexampleSet_anti` | [`Defs.lean`](Papers/arxiv_2307_03940/Defs.lean) |
| **Eq. (1)** (Bargmann–Gabor relation) | `gabor_bargmann_relation`, `norm_gaborTransform_eq_norm_bargmannTransform` | [`Defs.lean`](Papers/arxiv_2307_03940/Defs.lean) |
| **Eq. (2)** (Fock multipliers $H^\pm_\delta$) | `fockMultiplier`, `fockMultiplier_eq_mul_shifted`, `norm_fockMultiplier_eq_on_horizontalLines` | [`Density.lean`](Papers/arxiv_2307_03940/Density.lean) |
| **Theorem 3.1** (Density of $\mathfrak{C}(\mathbb{R} \times a\mathbb{Z})$) | `dense_counterexampleSet_horizontalLines`, `dense_counterexampleSet_horizontalLines_set` | [`Density.lean`](Papers/arxiv_2307_03940/Density.lean) |
| **Remark 3.2** (Direct perturbation when $\mathcal{B} f \cdot \mathrm{e}^{\pi z / a} \in L^2(\mu_\pi)$) | `exists_counterexample_perturb_of_memLp` | [`Density.lean`](Papers/arxiv_2307_03940/Density.lean) |
| **Theorem 3.3** (Density of $\mathfrak{C}(\Lambda)$ for parallel lines and lattices) | `dense_counterexampleSet`, `dense_counterexampleSet_parallelLines`, `dense_counterexampleSet_lattice` | [`Density.lean`](Papers/arxiv_2307_03940/Density.lean) |
| **Example 3.4** (Hermite functions $H_n$ and perturbations $g^+_\delta$) | `hermiteSignal`, `bargmannTransform_hermiteSignal`, `coeFn_hermiteSignal`, `gaborTransform_hermiteSignal`, `hermitePerturbedSignal`, `hermitePerturbedSignal_mem_counterexampleSet`, `gaborTransform_hermitePerturbedSignal` | [`HermiteExample.lean`](Papers/arxiv_2307_03940/HermiteExample.lean) |
| **Figure 1** (Concrete spectrogram instance at $n=5$, $a=1/4$, $\delta = \frac{1}{50}\exp(-10\pi)$) | `hermiteFivePerturbed_mem_counterexampleSet` | [`HermiteExample.lean`](Papers/arxiv_2307_03940/HermiteExample.lean) |
| **Theorem 4.1** (Gaussian uniqueness on $a\mathbb{Z}^2$, $0 < a < 1$) | `gabor_gaussian_uniqueness`, `normalizedGaussian_not_mem_counterexampleSet_quadraticLattice`, `counterexampleSet_quadraticLattice_ne_univ`, `dense_and_ne_univ_counterexampleSet_quadraticLattice` | [`GaussianUniqueness.lean`](Papers/arxiv_2307_03940/GaussianUniqueness.lean) |
| **Lemma 4.2** (Unimodular constancy in $\mathcal{F}^2(\mathbb{C})$ on $a\mathbb{Z} + \mathrm{i}a\mathbb{Z}$) | `bargmannFock_const_of_norm_eq_one_on_quadraticLattice`, `bargmannTransform_normalizedGaussian` | [`GaussianUniqueness.lean`](Papers/arxiv_2307_03940/GaussianUniqueness.lean) |
| **Theorem 4.3** (Iyer–Pfluger uniqueness theorem) | `iyerPfluger_uniqueness`, `Complex.isConst_of_limsup_log_maxModulus_div_sq_lt_pi_div_two` | [`GaussianUniqueness.lean`](Papers/arxiv_2307_03940/GaussianUniqueness.lean), [`IyerPfluger.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Complex/IyerPfluger.lean) |

## Scope

Every definition, equation, theorem, lemma, remark, and explicit mathematical example in `final.tex` (`arXiv:2307.03940v1`) is formalized. Figure 1 (`Gabor_Hermite.pdf`, `counterexample.pdf`) illustrates the 3D spectrogram magnitudes of $H_5$ and $g^+_\delta$ at $(n, a, \delta) = (5, 1/4, \frac{1}{50}\exp(-10\pi))$; the underlying mathematical formulas and membership in $\mathfrak{C}(\mathbb{R} \times \tfrac{1}{4}\mathbb{Z})$ are formalized in [`Papers/arxiv_2307_03940/HermiteExample.lean`](Papers/arxiv_2307_03940/HermiteExample.lean).

## Formalization Notes

- **Theorem 4.3 (`iyerPfluger_uniqueness`)**: In standard complex analysis, $\limsup_{r \to \infty} \log M_h(r) / r^2 < \pi / 2$ is evaluated in $[-\infty, +\infty]$. Because Lean's `ℝ`-valued `Filter.limsup` returns a default real value unless the sequence is bounded above along `Filter.atTop`, `iyerPfluger_uniqueness` explicitly includes the side condition `hbdd_limsup : Filter.IsBoundedUnder (· ≤ ·) Filter.atTop (fun r : ℝ ↦ Real.log (Complex.maxModulus h r) / r ^ 2)`, which is discharged explicitly in the proof of Lemma 4.2 (`bargmannFock_const_of_norm_eq_one_on_quadraticLattice`).
- **Theorem 3.1 (`dense_counterexampleSet_horizontalLines`, `dense_counterexampleSet_horizontalLines_set`)**: Both the rotated/shifted line-family representation `parallelLinesSet 0 a (0, 0)` and the explicit coordinate set `{p : ℝ × ℝ | ∃ k : ℤ, p.2 = a * (k : ℝ)}` are formalized and proved equivalent in `parallelLinesSet_zero_zero`.
- **Section 4 closing remark**: The final remark of Section 4 in `arXiv:2307.03940v1` is expository prose contrasting Theorem 4.1 with shift-invariant uniqueness results in external literature and contains no standalone formal claim.

## Source & Attribution

- **Title**: *Uncovering the limits of uniqueness in sampled Gabor phase retrieval: A dense set of counterexamples in $L^2(\mathbb{R})$*
- **Authors / Creators**: Rima Alaifari, Francesca Bartolucci, Matthias Wellershoff
- **Copyright**: Copyright © 2023 the author(s)
- **Source & Identifiers**: [`arXiv:2307.03940v1`](https://arxiv.org/abs/2307.03940) (`DOI: 10.1109/SampTA59647.2023.10301382`)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Warranty Disclaimer**: As provided under Section 5 of CC BY 4.0 ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)), the original material is licensed as-is without warranties of any kind.
- **Adaptation / Modification Notice**: This Lean 4 formalization and accompanying documentation are an AI-generated adapted work translating the definitions, theorem statements, and proofs of `arXiv:2307.03940v1` into formal Lean 4 code.
- **Non-Endorsement Notice**: Neither the original authors nor any licensor endorses this adapted Lean 4 formalization.
