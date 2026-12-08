# Some Fixed Points Results for Extended Nonlinear Contractions Defined on $d$-CS Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **I. D. Aranđelović and Z. D. Mitrović**, *Some fixed points results for extended nonlinear contractions defined on $d-CS$ spaces* (`arXiv:2309.10429`).

## Formalization Notes

All source citations below refer to the compiled LaTeX manuscript of I. D. Aranđelović and
Z. D. Mitrović, *Some fixed points results for extended nonlinear contractions defined on $d-CS$
spaces* (`arXiv:2309.10429`, 2023-09-19) in `main.tex`.

### 1. Neighborhood-Basis Claim in Proposition 3.3

- **Source location**: `main.tex`, Section 3, lines 254–261.
- **Note**: Proposition `\label{P3.1}` states:
  > If $(X, d, \tau_d)$ is a $d-C$ space, then the family $\{B(x, r) : r > 0\}$ forms a local
  > basis at $x$. Also, if $d(x_n, x) \to 0$ then $x_n \to x$ in the topology $\tau_d$.

  The proof on lines 257–258 establishes that every $\tau_d$-open neighborhood $U$ of $x$ contains
  $B(x, \eta)$ for some $\eta > 0$, from which the second conclusion ($d(x_n, x) \to 0 \implies
  x_n \to x$ in $\tau_d$, the only part invoked later in Section 4) follows unconditionally. For
  $\{B(x, r) : r > 0\}$ to form a neighborhood basis at $x$ in $\tau_d$, however, each positive-radius
  ball $B(x, r)$ must also belong to $\mathcal{N}_{\tau_d}(x)$, which need not hold in a general
  $d$-C space — either on Example 3.2 ($X = [0, 1]$, $d(x, y) = 1 - |x - y|$, where
  $1 \notin B(1, 1) = [0, 1)$) or on a symmetric space satisfying `(A1)` and `(A2)` (where
  $x \in B(x, r)$ for all $r > 0$, yet $B(x, r)$ can have empty interior at $x$ in $\tau_d$, as in
  Arhangel'skii's sequential fan on $\mathbb{N} \times \mathbb{N}$).
- **Lean counterexamples**:
  - `Papers.arxiv_2309_10429.errata_prop3_1_not_mem_nhds_unitIntervalRevDist` in
    `Papers/arxiv_2309_10429/DCSpaces.lean` (on Example 3.2, `unitIntervalRevDist`).
  - `Papers.arxiv_2309_10429.errata_prop3_1_zero_diag_symmetric_not_hasBasis` in
    `Papers/arxiv_2309_10429/DCSpaces.lean` (on $\mathbb{N} \times \mathbb{N}$ with the symmetric
    distance `fanSeqSymDist` satisfying `(A1)` and `(A2)`, where
    $B((0, 0), 1) \notin \mathcal{N}_{\tau_d}((0, 0))$).
- **Amended statements**: `exists_dBall_subset_of_isOpen_dcTopology`,
  `tendsto_dcTopology_of_dConvergesTo`, `hasBasis_nhds_dcTopology_iff`, and
  `IsQuasiMetric.hasBasis_nhds_dcTopology` in `Papers/arxiv_2309_10429/DCSpaces.lean`.

### 2. Distinct-Map Left Completeness in Lemma 3.9

- **Source location**: `main.tex`, Section 3, lines 316–329.
- **Note**: Lemma `\label{L3.1}` defines $d_*(x, y) = 0$ for $x = y$ and
  $d_*(x, y) = \max\{d(x, y), d(f(x), g(y)), \ldots, d(f^n(x), g^n(y))\}$ for $x \ne y$, where
  $f, g : X \to X$ are two left sequentially $d$-continuous mappings on a $d$-CS space $(X, d,
  \tau_d)$ satisfying `(W3)` and `(JMS)`, and asserts that $(X, d_*, \tau_{d_*})$ is left complete
  ($d$-CS). In the proof (lines 327–328), left Cauchyness of $(x_j)$ in $d_*$ implies left
  Cauchyness in $d$, giving a limit $z \in X$ with $d(x_j, z) \to 0$. Left sequential
  $d$-continuity then yields $d(f^i(x_j), f^i(z)) \to 0$ and $d(g^i(x_j), g^i(z)) \to 0$, whereas
  $d_*(x_j, z) \to 0$ requires $d(f^i(x_j), g^i(z)) \to 0$. When $f = g$ (which is the single-map
  case actually used in Theorem 4.6), $f^i(z) = g^i(z)$ and $(X, d_*, \tau_{d_*})$
  is indeed left complete ($d$-CS) unconditionally (inheriting `(W3)` and `(JMS)` whenever
  $d(x, x) = 0$, or unconditionally on the non-zeroed-diagonal `uncondIterMaxDist`); for distinct
  maps $f \ne g$, however, a left $d_*$-Cauchy sequence can fail to converge in both $d_*$ and
  $\tau_{d_*}$.
- **Lean counterexample**:
  `Papers.arxiv_2309_10429.errata_lemma3_1_distinct_maps_counterexample` in
  `Papers/arxiv_2309_10429/IterMaxDist.lean` (on `Fin 3 × Option ℕ` with `l31Dist` satisfying
  `(A1)`, `IsDCSSpace`, `SatisfiesW3`, and `SatisfiesJMS`, and left sequentially $d$-continuous
  maps `l31MapF` and `l31MapG` at $n = 1$).
- **Amended statements**: `isDCSSpace_iterMaxDist`, `satisfiesW3_iterMaxDist`,
  `satisfiesJMS_iterMaxDist`, `isDCSSpace_uncondIterMaxDist`, `satisfiesW3_uncondIterMaxDist`, and
  `satisfiesJMS_uncondIterMaxDist` in `Papers/arxiv_2309_10429/IterMaxDist.lean`.

### 3. Completeness and Limit Uniqueness in Theorem 5.1

- **Source location**: `main.tex`, Section 5, lines 540–548 and
  line 625.
- **Note**:
  1. The theorem statement on line 540 writes *"Let $(X, d)$ be a quasi-metric space"*, omitting
     left completeness (`Definition 2.7`), which is explicitly invoked on line 625
     of the proof (*"It is convergent because $(X, d)$ is complete"*).
  2. On line 625, after obtaining a left $d$-limit $y \in X$ of the Picard sequence $(x_n)$
     ($\lim d(x_n, y) = 0$), the proof writes *"Then $\lim f(x_n) = y$, because $f$ is left
     sequentially $d$-continuous."* Left sequential $d$-continuity gives $\lim d(f(x_n), f(y)) = 0$
     alongside the shifted limit $\lim d(f(x_n), y) = 0$. In an asymmetric quasi-metric space,
     $\lim d(u_n, y) = 0$ and $\lim d(u_n, z) = 0$ need not imply $y = z$ without sequential limit
     uniqueness `(W3)` (which holds automatically on metric spaces and on quasi-symmetric
     quasi-metric spaces such as Example 2.6, $d(x, y) = |y - x| + (y - x) / 2$).
- **Lean counterexamples**:
  - `Papers.arxiv_2309_10429.errata_thm5_1_incomplete_counterexample` in
    `Papers/arxiv_2309_10429/QuasiMetricFixedPoint.lean`: on $X = (0, 1]$ equipped with Wilson's
    quasi-metric (`iocWilsonQuasiMetric`, satisfying `IsQuasiMetric` and `SatisfiesW3`),
    $f(x) = x / 2$ is left sequentially $d$-continuous and satisfies the contraction inequality
    with $\psi_1 = \psi_2 = \psi_3 = (\cdot / 2) \in \Phi$, yet has no fixed point in $(0, 1]$.
  - `Papers.arxiv_2309_10429.errata_thm5_1_complete_not_w3_counterexample` in
    `Papers/arxiv_2309_10429/QuasiMetricFixedPoint.lean`: on $X = \mathbb{N}$ equipped with
    $d(x, y) = 2^{-x}$ for $x \ne y$ and $d(x, x) = 0$ (`natTailQuasiMetric`), $(\mathbb{N}, d)$
    is a left-complete quasi-metric space (`IsCompleteQuasiMetric`) and $f(x) = x + 1$ is a left
    sequentially $d$-continuous Banach $1/2$-contraction with $\psi_1 = \psi_2 = \psi_3 =
    (\cdot / 2) \in \Phi$, yet $f$ has no fixed point in $\mathbb{N}$.
- **Amended statements**:
  `existsUnique_fixedPt_of_completeQuasiMetric_extended_memPhi` (under `IsCompleteQuasiMetric d`
  and `SatisfiesW3 d`) and `existsUnique_fixedPt_of_quasiSymmetric_completeQuasiMetric_extended_memPhi`
  (where quasi-symmetry $d(y, x) \le C d(x, y)$ discharges both `(W3)` and the continuity
  hypothesis) in `Papers/arxiv_2309_10429/QuasiMetricFixedPoint.lean`.

## Source & Attribution

- **Title**: *Some fixed points results for extended nonlinear contractions defined on $d-CS$ spaces*
- **Author(s)**: Zoran D. Mitrovic, Ivan D. Arandjelovic (appearing as I. D. Aranđelović and Z. D. Mitrović in the manuscript)
- **Copyright**: Copyright © 2023 Zoran D. Mitrovic, Ivan D. Arandjelovic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10429 (`arXiv:2309.10429v1`, posted 2023-09-19); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations in this formalization are proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproven conjecture hypotheses:

- **Comparison functions and Picard iteration (§2.1, §2.3, §4)**:
  Picard orbits (`picardIter`), Banach, nonlinear, and extended nonlinear contractions (`IsContraction`, `IsNonlinearContraction`, `IsExtendedNonlinearContraction`), the Adamović / Aranđelović–Kečkić positive-iterate fixed-point and convergence principle (`existsUnique_fixedPt_of_iterate`, `tendsto_picardIter_of_forall_iterate`), comparison functions on $\mathbb{R}_{\ge 0}$ (`IsComparisonFun`), right and left upper limits (`rightLimsup`, `leftLimsup`), Boyd–Wong, Browder, and Zitarosa comparison criteria, flat-interval and iterate-decay propositions (`exists_Ioo_eq_of_monotone_rightLimsup_eq`, `tendsto_iterate_zero_of_rightLimsup_lt_or_exists_Ioo_le`), the comparison class $\Phi$ (`MemPhi`), the running-supremum envelope (`supComparison`, `memPhi_supComparison`), positive iterates of monotone elements of $\Phi$ (`MemPhi.iterate_of_monotone`), the piecewise non-Boyd–Wong witness `truncatedHalfPhi`, and finite-family monotone envelopes (`exists_monotone_memPhi_le`).
- **Generalized metric axioms, $d$-C topologies, `(W3)`, `(JMS)`, and $d$-CS spaces (§2.2, §3)**:
  Axioms `(A0)`–`(A3)` (`SatisfiesA0`–`SatisfiesA3`), dislocated/pseudo-metric, metric, symmetric, pseudo quasi-metric, and quasi-metric spaces (`IsDislocatedMetric`, `IsMetricDist`, `IsSymmetricDist`, `IsPseudoQuasiMetric`, `IsQuasiMetric`), Wilson's asymmetric complete quasi-metric on $\mathbb{R}$ (`wilsonQuasiMetric`), left Cauchy sequences and left completeness (`IsLeftCauchy`, `IsCompleteQuasiMetric`), the $d$-C topology $\tau_d$ (`setDist`, `dcTopology`), open-set left-ball containment and $\tau_d$-convergence (`exists_dBall_subset_of_isOpen_dcTopology`, `tendsto_dcTopology_of_dConvergesTo`, `hasBasis_nhds_dcTopology_iff`), the reverse-distance example on $[0, 1]$ (`unitIntervalRevDist`), left sequential $d$-continuity (`IsLeftSeqContinuous`), Fréchet's `(W3)` and Jachymski–Matkowski–Świątkowski's `(JMS)` (`SatisfiesW3`, `SatisfiesJMS`), the three-way equivalence characterizing `(JMS)` (`satisfiesJMS_tfae`, `satisfiesJMS_iff_exists_max_lt`), $d$-CS spaces (`IsDCSSpace`), iterated-maximum distances (`iterMaxDist`, `uncondIterMaxDist`), and bridges showing that complete metric spaces, complete symmetric spaces, complete quasi-metric / quasi-$b$-metric spaces, and complete $b$-metric spaces are $d$-CS spaces.
- **Main fixed-point theorems on $d$-CS spaces (§4)**:
  Unconditional unique fixed-point existence and global Picard-iterate convergence in both $d$ and $\tau_d$ on nonempty $d$-CS spaces satisfying `(W3)` and `(JMS)` under the small-scale supremum bound (`existsUnique_fixedPt_of_supComparison_le_half`), for general nonlinear $\Phi$-contractions (`existsUnique_fixedPt_of_memPhi`), for extended nonlinear contractions with $\varphi_1, \varphi_2, \varphi_3 \in \Phi$ (`existsUnique_fixedPt_of_extended_memPhi`), and for Marjanović iterated-maximum $\Phi$-contractions (`existsUnique_fixedPt_of_iterate_max_memPhi`), together with concrete non-metric, non-Boyd–Wong witnesses on $([0, 1], (x - y)^2)$ and $(\mathbb{R}, (x - y)^2)$.
- **Fixed-point results on quasi-metric spaces (§5)**:
  Forward and backward step decay, left Cauchyness of Picard orbits, orbit coalescence, and fixed-point uniqueness on general quasi-metric spaces, the repaired extended nonlinear contraction fixed-point theorem on left-complete quasi-metric spaces satisfying `(W3)` (`existsUnique_fixedPt_of_completeQuasiMetric_extended_memPhi`), Pasicki-type continuity-free extensions on quasi-symmetric complete quasi-metric spaces and complete metric spaces, and an asymmetric non-Boyd–Wong extended-contraction witness on $(\mathbb{R}, d_{\mathrm{Wilson}})$.

## Section-to-Module Mapping

| Paper Section (`arXiv:2309.10429`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2309_10429/` | Re-exports all five modules below |
| §2.1 Fixed point theory, §2.3 Comparison functions, & §4 Class $\Phi$ | `Papers/arxiv_2309_10429/ComparisonFunctions.lean` | `picardIter`, `IsContraction`, `IsNonlinearContraction`, `IsExtendedNonlinearContraction`, `existsUnique_fixedPt_of_iterate`, `tendsto_picardIter_of_forall_iterate`, `IsComparisonFun`, `rightLimsup`, `leftLimsup`, `exists_Ioo_eq_of_monotone_rightLimsup_eq`, `tendsto_iterate_zero_of_rightLimsup_lt_or_exists_Ioo_le`, `MemPhi`, `supComparison`, `memPhi_supComparison`, `MemPhi.iterate_of_monotone`, `truncatedHalfPhi`, `exists_monotone_memPhi_le` |
| §2.2 Topological definitions & §3 The $d$-CS spaces | `Papers/arxiv_2309_10429/DCSpaces.lean` | `IsDislocatedMetric`, `IsMetricDist`, `IsSymmetricDist`, `IsPseudoQuasiMetric`, `IsQuasiMetric`, `wilsonQuasiMetric`, `isCompleteQuasiMetric_wilsonQuasiMetric`, `dBall`, `DConvergesTo`, `IsLeftCauchy`, `IsCompleteQuasiMetric`, `setDist`, `dcTopology`, `exists_dBall_subset_of_isOpen_dcTopology`, `tendsto_dcTopology_of_dConvergesTo`, `hasBasis_nhds_dcTopology_iff`, `unitIntervalRevDist`, `errata_prop3_1_not_mem_nhds_unitIntervalRevDist`, `fanSeqSymDist`, `errata_prop3_1_zero_diag_symmetric_not_hasBasis`, `IsLeftSeqContinuous`, `SatisfiesW3`, `SatisfiesJMS`, `satisfiesJMS_tfae`, `IsDCSSpace` |
| §3 Iterated-maximum distances & $d$-CS space hierarchy bridges | `Papers/arxiv_2309_10429/IterMaxDist.lean` | `iterMaxDist`, `isDCSSpace_iterMaxDist`, `satisfiesW3_iterMaxDist`, `satisfiesJMS_iterMaxDist`, `uncondIterMaxDist`, `isDCSSpace_uncondIterMaxDist`, `errata_lemma3_1_distinct_maps_counterexample`, `IsQuasiBMetric`, `IsCompleteQuasiBMetric.isDCSSpace`, `IsCompleteSymmetric.isDCSSpace`, `isDCSSpace_of_bMetric` |
| §4 Main results | `Papers/arxiv_2309_10429/MainResults.lean` | `existsUnique_fixedPt_of_supComparison_le_half`, `existsUnique_fixedPt_of_memPhi`, `existsUnique_fixedPt_of_extended_memPhi`, `existsUnique_fixedPt_of_iterate_max_memPhi`, `unitIntervalHalfMap_unique_fixedPt_zero`, `intendedDomain_unbounded_nonmetric_witness` |
| §5 Fixed point result on quasi-metric space | `Papers/arxiv_2309_10429/QuasiMetricFixedPoint.lean` | `isLeftCauchy_picardIter_of_quasiMetric_extended_memPhi`, `tendsto_dist_picardIter_zero_of_quasiMetric_extended_memPhi`, `existsUnique_fixedPt_of_completeQuasiMetric_extended_memPhi`, `existsUnique_fixedPt_of_quasiSymmetric_completeQuasiMetric_extended_memPhi`, `existsUnique_fixedPt_of_completeMetricSpace_extended_memPhi`, `errata_thm5_1_incomplete_counterexample`, `errata_thm5_1_complete_not_w3_counterexample`, `exists_wilsonQuasiMetric_extended_contraction_witness` |

See `## Formalization Notes` for three statement discrepancies noted during formalization of `arXiv:2309.10429`.
