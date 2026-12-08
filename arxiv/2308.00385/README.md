# Phase Retrieval in Fock Space and Perturbation of Liouville Sets

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Authors**: Philipp Grohs, Lukas Liehr, Martin Rathmair
- **Title**: *Phase retrieval in Fock space and perturbation of Liouville sets*
- **Preprint / Publication**: `arXiv:2308.00385` (dated `2025-03-06`), *Revista Matemática Iberoamericana*, DOI: https://doi.org/10.4171/rmi/1517
- **Umbrella Module**: `Papers/arxiv_2308_00385/` (`namespace Papers.arxiv_2308_00385`)

## Scope

Every definition, construction, lemma, proposition, theorem, corollary, and sharpness/counterexample remark of `arXiv:2308.00385` is formalized inside `namespace Papers.arxiv_2308_00385` on canonical `Mathlib` and `PaperLib` Bargmann–Fock, reproducing-kernel Hilbert space, Beurling-density, short-time Fourier / Gabor, and probability carriers (`Complex.BargmannFockSpace`, `Complex.MultiBargmannFockSpace`, `RKHS.IsSamplingSet`, `Complex.IsFockUniquenessSet`, `Complex.lowerBeurlingDensity`, `Complex.upperBeurlingDensity`, `Metric.IsUniformlyDiscrete`, `Gabor.stft`, `Gabor.bargmannTransformPi`, `MeasureTheory.pdf.IsUniform`, `ProbabilityTheory.iIndepFun`).

All declarations depend only on **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external `megatheorem` axioms or unproved conjecture hypotheses. Figures 1–5 (`fig1.png`–`fig5.png`) in the source paper are illustrative geometric and schematic diagrams for Theorems 2.4, 2.8, and 2.12; all mathematical sets, sublattice partitions, and perturbation constructions they depict are formalized directly. Two minor source-formula discrepancies (an omitted $2^{1/4}$ prefactor in the Bargmann transform display Eq. (2) in Section 1, `main.tex:102-104`, and an un-reindexed `argmin` factor in the Seip generating product $g_\Gamma$) are documented with formal counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2308_00385/` | Umbrella module re-exporting all 17 modules of the formalization. |
| `Papers/arxiv-2308.00385/Defs.lean` | Definitions and basic API: Fock/Gabor phase retrieval (`IsFockPhaseRetrievalSet`, `IsGaborPhaseRetrievalSet`), Liouville and $1/2$-, $1/4$-Liouville sets, uniform distribution (`IsUniformlyDistributed`), $f$-closeness and uniform closeness (`IsFClose`, `IsDeltaUniformlyClose`, `IsUniformlyClose`), triangle angles (`triVertexAngle`, `triMiddleAngle`), noncollinearity and `IsAngleCondition`, symmetry classes (`realL2`, `evenL2`, `evenRealL2`, `symEven`, `symConj`, `symEvenConj`, `reflectionInvariantLattices`), `fockKernelDist`, `dirDeriv`. |
| `Papers/arxiv-2308.00385/SquareWeierstrass.lean` | Normalized square-lattice Weierstrass sigma product (`weierstrassSquareProdN`), uniform convergence on compacta, lattice periodicity, and distance lower bounds (`main.tex:487-495`). |
| `Papers/arxiv-2308.00385/SeipGenerating.lean` | Reindexed Seip generating function (`reindexedSeq`, `seipGeneratingFun`), growth estimates, and node derivative lower bound `exists_deriv_lowerBound_seipGeneratingFun` (`main.tex:492-507`). |
| `Papers/arxiv-2308.00385/LagrangeInterpolation.lean` | Residue-sum Lagrange interpolation formula `lagrange_seipGeneratingFun_eq_tsum` (`main.tex:511-517`), uniform translation closeness `exists_isDeltaUniformlyClose_sub_shift` (`main.tex:521-530`), and literal-product counterexample `deriv_unindexedLiteralFun_counterexample_eq_zero`. |
| `Papers/arxiv-2308.00385/FockEstimates.lean` | Section 5 auxiliary estimates: Wronskian-product uniqueness (`phaseEquiv_of_wronskian_product_eq_zero`), kernel metric bounds (`fockKernelDist_eq_sqrt`, `fockKernelDist_le_of_euclidNorm`), real-part Lipschitz bound (`abs_re_le_norm_mul_fockKernelDist`), Haslinger derivative bound (`norm_deriv_bargmannFock_le`), $F'\overline{F}$ two-variable Fock estimate (`fPrimeFStar_mem_multiFock_and_norm_le`), zero-perturbation estimate (`zeroPerturbation_bound`), Liouville perturbation stability (`isFockLiouvilleSet_of_isFClose`), and Wronskian Fock membership (`wronskian_mem_fock_two_mul`). |
| `Papers/arxiv-2308.00385/DeterministicPhaseRetrieval.lean` | Proof of Theorem 2.4 (`isFockPhaseRetrievalSet_of_isAngleCondition`, `isFockPhaseRetrievalSet_of_areUniformlyNoncollinear`) and Remark 6.1 sharpness counterexamples (`not_isFockPhaseRetrievalSet_parallel_lines`, `not_isFockPhaseRetrievalSet_lattice`, `exists_isFClose_not_isFockPhaseRetrievalSet_of_lattice`, `exists_isAngleCondition_uniformlyClose_not_isFockPhaseRetrievalSet`). |
| `Papers/arxiv-2308.00385/PerelomovCritical.lean` | Bargmann–Fock shift membership (`bargmannFock_shift_mem`), finite-removal Liouville invariance (`IsFockLiouvilleSet.diff_finite`), Perelomov's uniqueness theorem (`perelomov_uniqueness`) with 1-point and 2-point critical-density removals (`perelomov_critical_remove_one`, `perelomov_critical_remove_two`), and critical-lattice non-Liouville theorem (`critical_lattice_not_liouville`). |
| `Papers/arxiv-2308.00385/LiouvilleSets.lean` | Section 4 results: uniform perturbations of square lattices are Liouville (`isFockLiouvilleSet_of_isUniformlyClose`), Whittaker–Iyer–Pfluger and Maitland corollaries (`isFockLiouvilleSet_gaussianIntegers`, `isFockLiouvilleSet_maitland_box`), stable sampling implies Liouville (`isFockLiouvilleSet_of_isSamplingSet`, `isFockLiouvilleSet_of_contains_isSamplingSet`), Theorem 2.6 lattice Liouville characterization (`isFockLiouvilleSet_lattice_iff`, `isFockLiouvilleSet_lattice_iff_density`), Phragmén–Lindelöf three-line Liouville set (`isFockLiouvilleSet_threeLineSet`), and Theorem 2.5 strict hierarchy $\mathcal{S}_S \subsetneq \mathcal{S}_L \subsetneq \mathcal{S}_U$ (`stableSamplingSupersets_ssubset_liouville_ssubset_uniqueness`). |
| `Papers/arxiv-2308.00385/HardyUncertainty.lean` | Theorem 2.7 discretized Gabor Hardy uncertainty principle (`gabor_hardy_uncertainty`), Gaussian optimality (`norm_gaborTransform_gaussian_le`), and unscaled Bargmann normalization witnesses (`literalBargmannTransform_gaussianWindowLp_ne_unitary`, `literalBargmannTransform_gaussianExp_ne_one`). |
| `Papers/arxiv-2308.00385/RandomAngleBounds.lean` | Measurability and strip-geometry bounds, Lemma 6.2 (`prob_triMiddleAngle_lt_three_uniform`, `prob_triMiddleAngle_lt_three_uniform_ball`), Lemma 6.6 (`prob_triMiddleAngle_conj_lt`, `prob_triMiddleAngle_conj_lt_ball`), countable Borel–Cantelli angle decay (`ae_isAngleCondition_of_countable_mem`), and finite-density Gaussian series summability (`summable_norm_mul_exp_neg_sq_of_hasBoundedDiskCounts`). |
| `Papers/arxiv-2308.00385/RandomPhaseRetrieval.lean` | Theorem 2.8 (Section 2.4) random perturbations of finite-density Liouville sets (`ae_isFockPhaseRetrievalSet_of_hasBoundedDiskCounts_prod`, `ae_isFockPhaseRetrievalSet_of_isUniformlyDistributed_prod`) and the fiberwise-independent countable-summable generalization (`ae_isFockPhaseRetrievalSet_of_countable_summable_prod`). |
| `Papers/arxiv-2308.00385/BargmannSymmetries.lean` | Bargmann symmetry characterizations (`bargmannTransformPi_image_realL2`, `bargmannTransformPi_image_evenL2`, `bargmannTransformPi_image_evenRealL2`), $\pm 1$ phase equivalence on $L^2(\mathbb{R},\mathbb{R})$ (`lpPhaseEquiv_realL2_iff`), and Gabor-to-Fock phase-retrieval reductions. |
| `Papers/arxiv-2308.00385/SymmetricPhaseRetrieval.lean` | Proposition 6.5 (Section 6.3) symmetric Fock phase retrieval from perturbed $1/2$- and $1/4$-Liouville sets (`isFockPhaseRetrievalSet_symConj_of_halfLiouville`, `isFockPhaseRetrievalSet_symEvenConj_of_quarterLiouville`). |
| `Papers/arxiv-2308.00385/UniformDensityInvariance.lean` | Invariance of `IsUniformlyDistributed` under uniform closeness, exponentially decaying perturbations, translations, reflections, disjoint unions, and set differences, plus index-2 diagonal and four-quadrant column sublattice partitions (`halfImagShift_diagSym_partition`, `quarterSublattice_partition`). |
| `Papers/arxiv-2308.00385/RandomGaborCore.lean` | Isometric pushforwards of planar uniform laws and Liouville-parameterized random Gabor phase-retrieval reductions on $L^2(\mathbb{R})$, $L^2(\mathbb{R},\mathbb{R})$, and $L^2_e(\mathbb{R},\mathbb{R})$. |
| `Papers/arxiv-2308.00385/DensityLowerBoundsCore.lean` | Explicit right-angled uniformly noncollinear perturbations (`rightPerturbA`, `rightPerturbB`, `rightPerturbC`) and deterministic Gabor density reductions parameterized by square/shifted-square Liouville hypotheses. |
| `Papers/arxiv-2308.00385/GaborPhaseRetrieval.lean` | Coordinate-axis reflection characterization of $\mathcal{L}$ (`mem_reflectionInvariantLattices_iff_axis_invariant`), failure of unperturbed $\Lambda \in \mathcal{L}$ on $L^2(\mathbb{R},\mathbb{R})$ (`not_isGaborPhaseRetrievalSet_realL2_of_mem_reflectionInvariantLattices`), unconditional random Gabor Theorems 2.9–2.11 (`ae_isGaborPhaseRetrievalSet_univ_lattice`, `ae_isGaborPhaseRetrievalSet_realL2`, `ae_separated_and_isGaborPhaseRetrievalSet_evenRealL2`), Lemma 6.7 (`isFockLiouvilleSet_lattice_sub`), unconditional Theorem 2.12 (`exists_gaborPhaseRetrievalSet_density_lower_bound`), and general Fock density existence (`exists_fockPhaseRetrievalSet_of_gt_twelve_mul_div_pi`). |

## Main Results Correspondence

| Paper Reference (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2308_00385`) |
|:--- |:--- |
| Theorem 2.4 (Section 2.2) | `isFockPhaseRetrievalSet_of_isAngleCondition`, `isFockPhaseRetrievalSet_of_areUniformlyNoncollinear` |
| Theorem 2.5 (Section 2.3) | `stableSamplingSupersets_ssubset_liouville_ssubset_uniqueness` |
| Theorem 2.6 (Section 2.3) | `isFockLiouvilleSet_lattice_iff`, `isFockLiouvilleSet_realMatrixLattice_iff`, `isFockLiouvilleSet_lattice_iff_density` |
| Theorem 2.7 (Section 2.3) | `gabor_hardy_uncertainty`, `norm_gaborTransform_gaussian_le` |
| Theorem 2.8 (Section 2.4) | `ae_isFockPhaseRetrievalSet_of_hasBoundedDiskCounts_prod`, `ae_isFockPhaseRetrievalSet_of_countable_summable_prod` |
| Theorem 2.9 (Section 2.5) | `ae_isGaborPhaseRetrievalSet_univ_lattice`, `ae_isGaborPhaseRetrievalSet_univ_lattice_fiberwise`, `ae_isGaborPhaseRetrievalSet_univ_realMatrixLattice` |
| Axis-invariant lattices $\mathcal{L}$ (Section 2.5, `main.tex:349-368`) | `mem_reflectionInvariantLattices_iff_axis_invariant`, `not_isGaborPhaseRetrievalSet_realL2_of_mem_reflectionInvariantLattices` |
| Theorem 2.10 (Section 2.5) | `ae_isGaborPhaseRetrievalSet_realL2`, `ae_isGaborPhaseRetrievalSet_realL2_upperHalf`, `ae_isGaborPhaseRetrievalSet_realL2_of_isUniformlyDistributed` |
| Theorem 2.11 (Section 2.5) | `ae_separated_and_isGaborPhaseRetrievalSet_evenRealL2`, `ae_separated_and_isGaborPhaseRetrievalSet_evenRealL2_of_isUniformlyDistributed` |
| Theorem 2.12 (Section 2.5) | `exists_gaborPhaseRetrievalSet_univ_of_gt_twelve`, `exists_gaborPhaseRetrievalSet_realL2_of_gt_six`, `exists_separated_gaborPhaseRetrievalSet_evenRealL2_of_gt_three`, `exists_gaborPhaseRetrievalSet_density_lower_bound` |
| Theorem 4.4 & Corollary 4.5 (Section 4.2) | `isFockLiouvilleSet_of_isUniformlyClose`, `isFockLiouvilleSet_of_isSamplingSet`, `isFockLiouvilleSet_of_contains_isSamplingSet` |
| Theorem 4.6 & Remark 4.7 (Section 4.2) | `perelomov_uniqueness`, `perelomov_critical_remove_one`, `perelomov_critical_remove_two`, `critical_lattice_not_liouville` |
| Section 5 (Proposition 5.1–Lemma 5.7) | `phaseEquiv_of_wronskian_product_eq_zero`, `fockKernelDist_le_of_euclidNorm`, `abs_re_le_norm_mul_fockKernelDist`, `fPrimeFStar_mem_multiFock_and_norm_le`, `zeroPerturbation_bound`, `isFockLiouvilleSet_of_isFClose`, `wronskian_mem_fock_two_mul` |
| Remark 6.1, Lemma 6.2, Proposition 6.5, Lemma 6.6, Lemma 6.7 (Section 6) | `exists_isAngleCondition_uniformlyClose_not_isFockPhaseRetrievalSet`, `prob_triMiddleAngle_lt_three_uniform`, `prob_triMiddleAngle_conj_lt`, `isFockPhaseRetrievalSet_symConj_of_halfLiouville`, `isFockPhaseRetrievalSet_symEvenConj_of_quarterLiouville`, `isFockLiouvilleSet_lattice_sub` |

## Formalization Notes

- **Title**: *Phase retrieval in Fock space and perturbation of Liouville sets*
- **Authors**: Philipp Grohs, Lukas Liehr, Martin Rathmair
- **Source**: `arXiv:2308.00385v3` (dated `2025-03-06`), *Revista Matemática Iberoamericana*, DOI: `10.4171/rmi/1517`

The notes below record mathematical discrepancies in the compiled source `main.tex` (`arXiv:2308.00385`, dated `2025-03-06`), together with their committed Lean 4 counterexamples on genuine carriers and the corresponding repairs proved in `Papers/arxiv-2308.00385/`.

---

### 1. Missing $2^{1/4}$ Normalization Factor in the Unitary Bargmann Transform (Section 1, Eq. (2), `main.tex:102-104`, and Section 4.2, `main.tex:671`)

- **Location in `arXiv:2308.00385`**: Section 1 (`main.tex:101-105`, Eq. (2)) and Section 4.2 (`main.tex:664-672`, proof of Theorem 2.7).
- **Source statement**: With the Gabor transform defined using the unnormalized Gaussian window $g(t) = e^{-\pi t^2}$ ($\|g\|_{L^2(\mathbb{R})} = 2^{-1/4}$),
  $$\mathcal{G}f(x,\omega) := \int_{\mathbb{R}} f(t) e^{-\pi (t-x)^2} e^{-2\pi i \omega t}\,\mathrm{d}t,$$
  Eq. (2) (`main.tex:102-104`) defines
  $$\mathcal{B}f(z) := \mathcal{G}f(\mathrm{Re}\,z, -\mathrm{Im}\,z)\cdot e^{-\pi i\,\mathrm{Re}(z)\mathrm{Im}(z) + \frac{\pi}{2}|z|^2}$$
  and states that $\mathcal{B}$ is a unitary operator from $L^2(\mathbb{R})$ onto $\mathcal{F}_\pi(\mathbb{C})$ (equipped in `main.tex:452-460` with the probability Gaussian measure $\mathrm{d}\mu_\pi(z) = e^{-\pi|z|^2}\,\mathrm{d}A(z)$), while Section 4.2 (`main.tex:671`) uses $\mathcal{B}^{-1}(1)(x) = e^{-\pi x^2}$.
- **Mathematical discrepancy and formal counterexample**: Because $\int_{\mathbb{R}} e^{-2\pi t^2}\,\mathrm{d}t = 1/\sqrt{2}$, the unscaled operator (`literalBargmannTransform` in `Papers/arxiv-2308.00385/HardyUncertainty.lean`) satisfies $\|\mathcal{B}f\|_{\mathcal{F}_\pi(\mathbb{C})} = 2^{-1/4}\|f\|_{L^2(\mathbb{R})}$ rather than preserving norms, and maps $f_0(x) = e^{-\pi x^2}$ to the constant function $1/\sqrt{2} \neq 1$. This is verified on `Gabor.gaussianWindowLp` and $f_0(x) = e^{-\pi x^2}$ in `HardyUncertainty.lean`:
  - `Papers.arxiv_2308_00385.literalBargmannTransform_gaussianWindowLp_ne_unitary`
  - `Papers.arxiv_2308_00385.literalBargmannTransform_gaussianExp_ne_one`
- **Formalization**: Including the standard factor $2^{1/4}$ gives the unitary Bargmann transform `Gabor.bargmannTransformPi`, related to the paper's unnormalized `gaborTransform` by `gaborTransform_mul_bargmannEta` ($\mathcal{G}f(\mathrm{Re}\,z,-\mathrm{Im}\,z)\,\eta(z) = 2^{-1/4}\,\mathcal{B}_\pi f(z)$). Since the nonzero scalar $2^{-1/4}$ cancels from pointwise modulus equalities and boundedness estimates, Theorem 2.7 (`gabor_hardy_uncertainty`) and all Gabor phase-retrieval results hold unchanged as stated.

---

### 2. Un-Reindexed Minimum-Modulus Node in the Seip Generating Product $g_\Gamma$ (`main.tex:494-499` and `502-507`)

- **Location in `arXiv:2308.00385`**: Section 4.1 (`main.tex:492-499` and Lemma 4.1 at `main.tex:502-507`).
- **Source statement**: Given $\beta > 0$ and a separated sequence $\Gamma = (\gamma_{mn})_{(m,n)\in\mathbb{Z}^2}$ that is $\Delta$-uniformly close to the square lattice $\Lambda_\beta = \sqrt{\pi/\beta}(\mathbb{Z} + i\mathbb{Z})$, Section 4.1 (`main.tex:498`) defines $\gamma_{00} = \mathrm{argmin}_{\gamma \in \Gamma,\, |\gamma| = \mathrm{dist}(\Gamma, 0)} \arg(\gamma)$ and writes
  $$g_\Gamma(z) := (z - \gamma_{00}) \cdot \prod_{\substack{(m,n)\in\mathbb{Z}^2 \\ (m,n)\neq (0,0)}} \left(1 - \frac{z}{\gamma_{mn}}\right)\exp\!\left(\frac{z}{\gamma_{mn}} + \frac{1}{2}\frac{z^2}{\lambda_{mn}^2}\right),$$
  stating in Lemma 4.1 (Section 4.1, `main.tex:502-507`) that $|g_\Gamma'(\gamma)| \ge C e^{-c|\gamma|\log|\gamma|} e^{\frac{\beta}{2}|\gamma|^2}$ with $C > 0$ for all $\gamma \in \Gamma$.
- **Mathematical discrepancy and formal counterexample**: When $\gamma_{00}$ occurs at an index $(m_0, n_0) \neq (0,0)$, the literal un-reindexed formula includes the factor $(1 - z/\gamma_{m_0,n_0})$ in the product over $(m,n) \neq (0,0)$ in addition to the leading factor $(z - \gamma_{00})$, while omitting $\gamma_{0,0}$ altogether. Consequently, $g_\Gamma$ has a zero of order at least $2$ at $\gamma_{00} = \gamma_{m_0,n_0}$, so $g_\Gamma'(\gamma_{m_0,n_0}) = 0$, violating the strictly positive lower bound in Lemma 4.1. Specifically, for $\beta = \pi$ ($\Lambda_\pi = \mathbb{Z} + i\mathbb{Z}$), the sequence $\gamma_{0,0} = 1$, $\gamma_{1,0} = 1/4$, and $\gamma_{mn} = m + in$ otherwise (`counterexampleSeq` in `Papers/arxiv-2308.00385/LagrangeInterpolation.lean`) is injective, $(3/4)$-separated, and $1$-uniformly close to $\Lambda_\pi$, with unique minimum-modulus index $(1,0)$ and vanishing derivative at $\gamma_{1,0} = 1/4$:
  - `Papers.arxiv_2308_00385.deriv_unindexedLiteralProdN_counterexample_eq_zero`
  - `Papers.arxiv_2308_00385.deriv_unindexedLiteralFun_counterexample_eq_zero`
- **Formalization**: Reindexing $\Gamma$ by transposing $(0,0)$ with `minNormArgIndex` prior to forming the Weierstrass product (`reindexedSeq` and `seipGeneratingFun` in `Papers/arxiv-2308.00385/SeipGenerating.lean`) preserves separation and uniform closeness to $\Lambda_\beta$, ensures every point of $\Gamma$ is a simple zero, and satisfies both the derivative lower bound `exists_deriv_lowerBound_seipGeneratingFun` and the Lagrange interpolation expansion `lagrange_seipGeneratingFun_eq_tsum` (Lemma 4.2, `main.tex:511-517`).

## Source & Attribution

- **Title**: *Phase retrieval in Fock space and perturbation of Liouville sets*
- **Author(s)**: Philipp Grohs, Lukas Liehr, Martin Rathmair
- **Copyright**: Copyright © 2025 Philipp Grohs, Lukas Liehr, Martin Rathmair (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.00385 (`arXiv:2308.00385`); DOI: https://doi.org/10.4171/rmi/1517; Revista Matemática Iberoamericana
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
