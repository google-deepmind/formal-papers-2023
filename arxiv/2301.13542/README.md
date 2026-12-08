# Theoretical Aspects in Penalty Hyperparameters Optimization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Title**: Theoretical aspects in penalty hyperparameters optimization
- **Authors**: Flavia Esposito, Laura Selicato, and Caterina Sportelli
- **Source**: `arXiv:2301.13542v1` (`main.tex`), published in
  *Mediterranean Journal of Mathematics* 20 (2023), 300 (DOI: `10.1007/s00009-023-02497-w`)
- **Axioms**: standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) only; no
  megatheorems, conjectures, or `sorry`s are used.

## Formalization Notes

Source: Flavia Esposito, Laura Selicato, and Caterina Sportelli, *Theoretical aspects in penalty
hyperparameters optimization*, `arXiv:2301.13542v1` (`main.tex`,
published in *Mediterranean Journal of Mathematics* 20 (2023), 300).

None.

## Source & Attribution

- **Title**: *Theoretical aspects in penalty hyperparameters optimization*
- **Author(s)**: Flavia Esposito, Laura Selicato, Caterina Sportelli
- **Copyright**: Copyright © 2023 Flavia Esposito, Laura Selicato, Caterina Sportelli (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.13542 (`arXiv:2301.13542v1`); DOI: https://doi.org/10.1007/s00009-023-02497-w; Mediterranean Journal of Mathematics, Volume 20, 2023, 300
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formal mathematical definition, proposition, theorem, corollary, and analytical remark in the
compiled manuscript `main.tex` is formalized in full:

- **Sections 2–3** (`BilevelAndEkeland.lean`): supervised and unsupervised bi-level penalty HPO
  formulations, continuity of the unique inner minimizer map and existence of bi-level minimizers
  under Hypothesis 1, and Ekeland's variational principle together with its $\sqrt{\varepsilon}$
  specialization (for both real-valued and proper extended-real functionals).
- **Section 4.1** (`HilbertExistence.lean` and `PerturbationAndConvergence.lean`): comparison and
  metrizability of the strong and weak topologies in finite vs. infinite dimensions, topological
  and sequential lower semicontinuity, the epigraph characterization of sequential weak lower
  semicontinuity, weak sequential closedness of closed convex sets, sequential weak lower
  semicontinuity of lower semicontinuous convex functionals, the generalized Weierstrass existence
  theorem on bounded closed convex subsets of real Hilbert spaces, and its coercive extension to
  unbounded closed convex subsets.
- **Section 4 (Perturbation & Subsequence Convergence)** (`PerturbationAndConvergence.lean`):
  growth and proper growth functions, limiting metric slope and metric stationarity, the Ekeland
  perturbation bounds for Taylor-like model functions (coincident and distinct minimizer cases),
  subsequence convergence to metric-stationary and smooth critical points, and the quadratic
  sufficient-decrease criterion implying vanishing step sizes.

Section 1 (motivational introduction), Algorithm 1 (informal gradient-update pseudocode), and
Sections 5–6 (application discussion and conclusions) contain no further mathematical theorems.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2301_13542/` | Umbrella module re-exporting the full formalization |
| `Papers/arxiv_2301_13542/BilevelAndEkeland.lean` | Bi-level HPO formulations (Eqs. (4), (5), (7), (8)–(9), (10), (11)), Hypothesis 1 existence theorem, Ekeland's variational principle (Theorem 1), and its $\sqrt{\varepsilon}$ corollary (Corollary 1) |
| `Papers/arxiv_2301_13542/HilbertExistence.lean` | Topological lower semicontinuity (Definitions 1–2), sequential lower semicontinuity (Definition 3), epigraph characterization (Proposition 3), Mazur weak sequential bridges (Propositions 4–5), generalized Weierstrass theorem (Theorem 6), coercivity localization (Remark 3), and coercive existence corollary (Corollary 2) |
| `Papers/arxiv_2301_13542/PerturbationAndConvergence.lean` | Weak vs. strong topology comparison and metrizability (Theorem 2), Taylor-like model perturbation theorem (Theorem 7 and Eq. (13)), subsequence convergence to stationary points (Corollary 3), and quadratic sufficient-decrease step-size convergence |

Supporting general-purpose results developed alongside this paper live in:

- `PaperLib/Analysis/NormedSpace/WeakTopology.lean`: finite- vs. infinite-dimensional
  comparison, strict coarseness, non-first-countability, and non-metrizability of `WeakSpace ℝ E`.
- `PaperLib/Analysis/Variational/TaylorModel.lean`: growth and proper growth functions, limiting
  metric slope, metric stationarity, Ekeland perturbation bounds for Taylor-like model functions,
  and subsequence convergence.

## Source-to-Lean Correspondence

| Compiled source item (`main.tex`) | Lean declaration(s) |
|:--- |:--- |
| Eqs. (4), (5) (Section 2) | `Papers.arxiv_2301_13542.innerArgmin`, `Papers.arxiv_2301_13542.responseFunction` |
| Hypothesis 1, Eq. (7) | `Papers.arxiv_2301_13542.responseFunction_eq_of_unique`, `Papers.arxiv_2301_13542.continuousOn_innerMinimizer_of_hypothesis`, `Papers.arxiv_2301_13542.continuousOn_responseFunction_of_hypothesis`, `Papers.arxiv_2301_13542.exists_bilevel_minimizer_of_hypothesis` |
| Eqs. (8)–(9) (Section 2) | `Papers.arxiv_2301_13542.supervisedInnerLoss`, `Papers.arxiv_2301_13542.supervisedOuterLoss` |
| Theorem 1 (Ekeland's variational principle) | `Papers.arxiv_2301_13542.ekeland_variational_principle`, `Papers.arxiv_2301_13542.ekeland_variational_principle_ereal` |
| Eqs. (10), (11) (Section 3) | `Papers.arxiv_2301_13542.unsupervisedOuterLoss`, `Papers.arxiv_2301_13542.unsupervisedInnerLoss` |
| Corollary 1 ($\rho = \sqrt{\varepsilon}$) | `Papers.arxiv_2301_13542.ekeland_sqrt_corollary`, `Papers.arxiv_2301_13542.ekeland_sqrt_corollary_ereal` |
| Theorem 2 (weak vs. strong topology) | `Papers.arxiv_2301_13542.weak_strong_topology_finiteDimensional`, `Papers.arxiv_2301_13542.weak_strong_topology_infiniteDimensional` |
| Definitions 1–2 (topological lower semicontinuity) | `Papers.arxiv_2301_13542.lowerSemicontinuous_iff_isClosed_sublevel_real`, `Papers.arxiv_2301_13542.lowerSemicontinuous_weakSpace_iff_isClosed_sublevel_real` |
| Definition 3 (sequential lower semicontinuity) | `Papers.arxiv_2301_13542.IsStrongSeqLowerSemicontinuous`, `TauCeti.IsWeakSeqLowerSemicontinuous` |
| Proposition 3 (epigraph characterization) | `Papers.arxiv_2301_13542.realEpigraph`, `Papers.arxiv_2301_13542.isWeakSeqLowerSemicontinuous_iff_isWeakSeqClosed_epigraph` |
| Proposition 4 (closed convex sets) | `Papers.arxiv_2301_13542.isWeakSeqClosed_of_isClosed_convex` |
| Proposition 5 (convex l.s.c. functionals) | `Papers.arxiv_2301_13542.isWeakSeqLowerSemicontinuous_of_lowerSemicontinuous_convex` |
| Theorem 6 (Hilbert existence) | `Papers.arxiv_2301_13542.exists_minimizer_hilbert_bounded` |
| Remark 3 & coercivity definition | `Papers.arxiv_2301_13542.IsCoercive`, `Papers.arxiv_2301_13542.isCoercive_iff_isNormCoercive`, `Papers.arxiv_2301_13542.exists_closedBall_minimizers_subset` |
| Corollary 2 (coercive Hilbert existence) | `Papers.arxiv_2301_13542.exists_minimizer_hilbert_coercive` |
| Theorem 7 and Eq. (13) (perturbation result) | `Papers.arxiv_2301_13542.perturbation_coincidence_slope_ereal`, `Papers.arxiv_2301_13542.perturbation_coincidence_fderiv_ereal`, `Papers.arxiv_2301_13542.perturbation_distinct_ereal`, `Papers.arxiv_2301_13542.perturbation_distinct` |
| Corollary 3 & sufficient decrease | `Papers.arxiv_2301_13542.subsequence_convergence_stationary_ereal`, `Papers.arxiv_2301_13542.subsequence_convergence_stationary`, `Papers.arxiv_2301_13542.subsequence_convergence_stationary_continuous`, `Papers.arxiv_2301_13542.tendsto_dist_zero_of_sufficient_decrease`, `Papers.arxiv_2301_13542.subsequence_convergence_of_sufficient_decrease`, `Papers.arxiv_2301_13542.fderiv_eq_zero_of_subsequence_convergence` |

## Intended-Domain Witnesses

Each module includes concrete non-degenerate witnesses confirming simultaneous satisfiability of
the main theorem hypotheses on their intended domains:

- `Papers.arxiv_2301_13542.exists_bilevel_hypothesis_witness`: Tikhonov-regularized quadratic
  bi-level problem on `EuclideanSpace ℝ (Fin 2)` and `Set.Icc (1 : ℝ) 2`.
- `Papers.arxiv_2301_13542.exists_ereal_ekeland_witness`: proper extended-real objective taking
  both finite values and `⊤` with an unattained infimum.
- `Papers.arxiv_2301_13542.exists_l2_bounded_and_coercive_minimizer_witness`: quadratic objective
  on the infinite-dimensional real Hilbert space `ℓ²(ℕ; ℝ)` over both a bounded non-compact closed
  ball and an unbounded closed half-space.
- `Papers.arxiv_2301_13542.exists_infiniteDim_hilbert_perturbation_and_convergence_witness`: damped
  quadratic Taylor-like model iteration on `ℓ²(ℕ; ℝ)` satisfying perturbation bounds, quadratic
  sufficient decrease, and convergence to a stationary point.
