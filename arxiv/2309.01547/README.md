# Formalization of *Discrepancies and their means* (`arXiv:2309.01547v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Discrepancies and their means*
- **Author(s)**: M. M. Skriganov
- **Copyright**: Copyright © 2023 M. M. Skriganov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.01547 (`arXiv:2309.01547v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a Lean 4 (`v4.36.0`) formalization of M. M. Skriganov's paper
*Discrepancies and their means* (`arXiv:2309.01547v1`, `main.tex`),
proved with zero `sorry`s **under standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) inside `namespace Papers.arxiv_2309_01547`.

All definitions, the Main Identity expressing the periodic box discrepancy in terms of alternants
of sub-torus mean values, Lemmas 1–3, the log-convexity interpolation inequality, and Lev's
equivalence between $L_\infty$ and shifted $L_q^*$ discrepancies are formalized in full, including
repairs and explicit counterexamples for three statement discrepancies in the source preprint (see
`## Formalization Notes` below):
1. Inclusion of $|\cdot|$ in the shifted sub-torus mean $\lambda_J^*[\mathscr{D}]$ (`shiftedPartialMean`,
   counterexample `erratum1_noAbs_counterexample`).
2. Correction of the exponent in Lemma 2 from $2^{d - |J|}$ to $2^{|J| - d}$
   (`two_zpow_mul_shiftedPartialMean_le_shiftedLpDiscrepancy`,
   `two_zpow_mul_shiftedPartialMean_le_shiftedLinfDiscrepancy`,
   counterexample `erratum2_lemma2_counterexample`).
3. Correction of the upper-bound constant $C_{d,q}$ in Lev's equivalence from $(5/2)^d$ to
   $4^d - 2^d$ for $1 \le q < \infty$ and $(4^d - 2^d)^{1/q} 3^{d/q - d}$ for $0 < q < 1$
   (`lev_equivalence_sharp`, `lev_equivalence`; $(5/2)^d$ proved for $d \le 1$ in
   `lev_equivalence_paperConst_of_le_one`, refuted at $d = 2, q = 1$ by
   `erratum3_levPaperConst_counterexample`).

All results use canonical upstream carriers: `UnitAddTorus (Fin d)` / `UnitAddCircle` from
`Mathlib.Topology.Instances.AddCircle.Real`, and `NumberTheory.Discrepancy`
(`axisBox`, `pointCount`, `localDiscrepancy`, `linfStarDiscrepancy`, `l2StarDiscrepancy`) from
`PaperLib.NumberTheory.Discrepancy.Basic` (bridged to `PeriodicPointSet` in
`DistributionDiscrepancy.lean`).

## Formalization Notes

Three minor statement discrepancies appear in the compiled source of M. M. Skriganov,
*Discrepancies and their means* (`main.tex`, `arXiv:2309.01547v1`), each paired below with an
explicit counterexample to the literal un-repaired expression and a complete proof of the sharp
repaired statement under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Absolute-Value Bars in $\lambda_J^*[\mathscr{D}]$ (`main.tex:322`, Lemma 1 `\label{eq:21}`)

- **Source location**: `main.tex`, lines 322, 348–350, and 357 (`arXiv:2309.01547v1`).
- **Discrepancy**: Line 322 defines the shifted sub-torus mean without absolute values:
  $$\lambda_J^*[\mathscr{D}] = \sup_{Z \in \mathbb{K}^d} \lambda_J[\mathscr{D} + Z].$$
  However, Lemma 1 (`main.tex:357`) invokes the bound
  $\lambda_J^{(\mathrm{alt})}[\mathscr{D} \mid Y_J] \le 2^{|J|} \lambda_J^*[\mathscr{D}]$, which
  uses the triangle inequality on alternating sums of $\lambda_J[\mathscr{D} + \dots]$ and therefore
  requires $|\lambda_J[\mathscr{D} + Z]|$ inside the supremum (matching the proof of Lemma 2 at
  lines 386 and 393, which writes $\lambda^*[\mathscr{D}] = \sup_Z |\lambda[\mathscr{D} + Z]|$).
- **Counterexample (`Papers.arxiv_2309_01547.erratum1_noAbs_counterexample`)**:
  On the nonempty three-point $1$-dimensional periodic distribution
  $\mathscr{D} = \{0, 1/4, 1/3\} + \mathbb{Z}$, the literal supremum without absolute values
  (`shiftedPartialMeanNoAbs`) satisfies
  $$\sup_{Z \in [0, 1]} \lambda_{\{0\}}[\mathscr{D} + Z] \le \frac{11}{12} < \frac{23}{24}
    \le \sup_{Z \in [0, 1]} |\lambda_{\{0\}}[\mathscr{D} + Z]|,$$
  and the literal Lemma 1 inequality without absolute values fails:
  $$\sum_{J \subseteq \{0\}} 2^{|J|} \lambda_J^{*,\mathrm{no\text{-}abs}}[\mathscr{D}]
    \le \frac{11}{6} < \frac{39}{20} \le L_\infty[\mathscr{D}].$$
- **Repaired formalization**:
  `Papers.arxiv_2309_01547.shiftedPartialMean` (`DistributionDiscrepancy.lean`) includes $|\cdot|$,
  and `Papers.arxiv_2309_01547.linfDiscrepancy_le_sum_two_pow_mul_shiftedPartialMean`
  (`MeanBounds.lean`) establishes Lemma 1 cleanly.

### 2. Sign Slip in the Exponent of Lemma 2 (`main.tex:376`)

- **Source location**: `main.tex`, lines 376 and 397–398 (`arXiv:2309.01547v1`).
- **Discrepancy**: Lemma 2 states that for $1 \le q \le \infty$ and every $J \subseteq [d]$,
  $$L_q^*[\mathscr{D}] \ge 2^{d - |J|} \lambda_J^*[\mathscr{D}].$$
  In the proof at lines 397–398, integrating $\lambda[\mathscr{D} + (Z_J, Z_{J'})]$ over the
  complementary sub-cube $Z_{J'} \in \mathbb{K}^{|J'|}$ (where $|J'| = d - |J|$) produces the
  factor $\prod_{j \in J'} \int_0^1 (1 - \{x_j\})\, dx_j = 2^{-|J'|}$. Because
  $-|J'| = -(d - |J|) = |J| - d$, this factor simplifies to $2^{|J| - d}$ rather than $2^{d - |J|}$
  for every proper subset $J \subsetneq [d]$.
- **Counterexample (`Papers.arxiv_2309_01547.erratum2_lemma2_counterexample`)**:
  On the nonempty $3$-dimensional integer lattice $\mathscr{D} = \mathbb{Z}^3$ ($d = 3$) with
  $J = \{0\}$ ($|J| = 1$), we have $\lambda_{\{0\}}^*[\mathbb{Z}^3] \ge |\lambda_{\{0\}}[\mathbb{Z}^3]| = 1/2$,
  whereas $L_q^*[\mathbb{Z}^3] \le 1$ and $L_\infty^*[\mathbb{Z}^3] \le 1$. Thus
  $$L_q^*[\mathbb{Z}^3] \le 1 < 2 \le 2^{3 - 1} \lambda_{\{0\}}^*[\mathbb{Z}^3]$$
  for every $q > 0$ and for $q = \infty$ (with either `shiftedPartialMean` or
  `shiftedPartialMeanNoAbs`).
- **Repaired formalization**:
  `Papers.arxiv_2309_01547.two_zpow_mul_shiftedPartialMean_le_shiftedLpDiscrepancy` ($1 \le q < \infty$)
  and `Papers.arxiv_2309_01547.two_zpow_mul_shiftedPartialMean_le_shiftedLinfDiscrepancy` ($q = \infty$)
  in `MeanBounds.lean` prove the sharp lower bound
  $2^{|J| - d} \lambda_J^*[\mathscr{D}] \le L_q^*[\mathscr{D}]$.

### 3. Constant $C_{d,q}$ in Lev's Equivalence (`main.tex:470–482`, `\label{eq:23}`–`\label{eq:24}`)

- **Source location**: `main.tex`, lines 470–482 (`\label{eq:23}`–`\label{eq:24}`) and lines 509–538 (`arXiv:2309.01547v1`).
- **Discrepancy**: Substituting the literal Lemma 2 exponent $2^{d - |J|}$ into Lemma 1 led line 511
  to $2^{-d} \sum_{J \subseteq [d]} 2^{2|J|} = (5/2)^d$ for $1 \le q < \infty$ (and
  $(5/2)^{d/q} 3^{d/q - d}$ for $0 < q < 1$). Substituting the corrected Lemma 2 bound
  $\lambda_J^*[\mathscr{D}] \le 2^{d - |J|} L_q^*[\mathscr{D}]$ (for $J \ne \emptyset$, noting
  $\lambda_\emptyset^*[\mathscr{D}] = 0$) into Lemma 1 yields instead
  $$L_\infty[\mathscr{D}] \le \sum_{\emptyset \ne J \subseteq [d]} 2^{|J|} \cdot 2^{d - |J|} L_q^*[\mathscr{D}]
    = (4^d - 2^d) L_q^*[\mathscr{D}]$$
  for $1 \le q < \infty$, and $(4^d - 2^d)^{1/q} 3^{d/q - d}$ for $0 < q < 1$. The source paper's
  constant $(5/2)^d$ still holds when $d \le 1$ (since $4^d - 2^d \le (5/2)^d$ for $d \in \{0, 1\}$),
  but fails in dimension $d = 2$ (and higher).
- **Counterexample (`Papers.arxiv_2309_01547.erratum3_levPaperConst_counterexample`)**:
  For $d = 2$, $q = 1$, $Q = 10^5$, and $M_{20} = 8{,}500{,}000$ ($M = 20 M_{20} = 1.7 \times 10^8$),
  `counter3Dist` (in `CounterexampleGrid.lean`, built on the zero-sum signed $4 \times 4$ Dirac
  kernel in `DiracKernelBound.lean`) perturbs a uniform $M \times M$ grid by deleting $50 Q^2$
  points and adding $50 Q^2$ half-grid-shifted points. This nonempty periodic distribution satisfies
  $L_1^*[\mathscr{D}] \le 5.45\, Q^2$ (`lpDiscrepancy_one_counter3Dist_shift_le`) and
  $L_\infty[\mathscr{D}] \ge 37\, Q^2$ (`linfDiscrepancy_counter3Dist_ge`), giving
  $$\left(\frac{5}{2}\right)^2 L_1^*[\mathscr{D}] \le \frac{25}{4} \cdot 5.45\, Q^2
    = 34.0625\, Q^2 < 37\, Q^2 \le L_\infty[\mathscr{D}].$$
- **Repaired formalization**:
  In `LevEquivalence.lean`, `Papers.arxiv_2309_01547.lev_equivalence_sharp` establishes the sharp
  repaired constant `levEquivSharpConst` ($4^d - 2^d$ for $1 \le q$ and $(4^d - 2^d)^{1/q} 3^{d/q - d}$
  for $0 < q < 1$), `Papers.arxiv_2309_01547.lev_equivalence` gives the pure-power constant
  `levEquivPowerConst` ($4^d$ and $4^{d/q} 3^{d/q - d}$), and
  `Papers.arxiv_2309_01547.lev_equivalence_paperConst_of_le_one` recovers `levPaperConst` for
  $d \le 1$.

## Module Map

- `Papers/arxiv_2309_01547/`: root umbrella module exporting all submodules below.
- `Papers/arxiv_2309_01547/PeriodicPointSet.lean`: $\mathbb{Z}^d$-periodic point sets
  `PeriodicPointSet d`, torus projection `toUnitTorus`, fundamental-domain lift `fromUnitTorus`,
  equivalence `periodicPointSetEquivFinsetTorus : PeriodicPointSet d ≃ Finset (UnitAddTorus (Fin d))`,
  `unitCubeReps`, `intLattice`, `ofFinset`, and shifts `torusShift`/`shift`.
- `Papers/arxiv_2309_01547/BoxDiscrepancy.lean`: periodic box indicator `fractBoxInd`,
  `periodicBoxUnion`, `partialBoxInd`/`boxInd`, `partialBoxVol`/`boxVol`, single-point discrepancy
  `partialPointDiscrepancy`/`pointDiscrepancy`, and sub-torus means
  `partialPointMean`/`pointMean` (`\label{eq:1}`–`\label{eq:6}`).
- `Papers/arxiv_2309_01547/MainIdentity.lean`: cube-vertex shift `cubeVertexShift`, `alternant`
  (`\label{eq:7}`–`\label{eq:8}`), `sawtooth` $\omega(x) = \frac{1}{2} - \{x\}$, and the Main
  Identity `pointDiscrepancy_eq_sum_alternant_partialPointMean` (`\label{eq:9}`–`\label{eq:13}`).
- `Papers/arxiv_2309_01547/DistributionDiscrepancy.lean`: distribution discrepancies
  `distLocalDiscrepancy`, `lpDiscrepancy`, `linfDiscrepancy`, `shiftedLpDiscrepancy`,
  `shiftedLinfDiscrepancy`, means `distPartialMean`, `shiftedPartialMean`,
  `shiftedPartialMeanNoAbs`, `distAlternantMean`, and bridge theorems
  `distLocalDiscrepancy_ofFinset_eq_localDiscrepancy`,
  `linfDiscrepancy_ofFinset_eq_linfStarDiscrepancy`, and
  `lpDiscrepancy_two_ofFinset_eq_l2StarDiscrepancy`.
- `Papers/arxiv_2309_01547/MeanBounds.lean`: distribution Main Identity
  `distLocalDiscrepancy_eq_sum_distAlternantMean`, Lemma 1
  `linfDiscrepancy_le_sum_two_pow_mul_shiftedPartialMean`, sub-cube shift
  averaging `integral_Icc_distMean_shift_compl`, repaired Lemma 2
  `two_zpow_mul_shiftedPartialMean_le_shiftedLpDiscrepancy` and
  `two_zpow_mul_shiftedPartialMean_le_shiftedLinfDiscrepancy`, monotonicity
  `lpDiscrepancy_mono`/`shiftedLpDiscrepancy_mono`, and Lemma 3
  `linfDiscrepancy_and_shiftedLinfDiscrepancy_bounds`.
- `Papers/arxiv_2309_01547/LevEquivalence.lean`: finite-$p$ and endpoint log-convexity
  interpolation `shiftedLpDiscrepancy_one_le_rpow_mul_rpow` and
  `shiftedLpDiscrepancy_one_le_rpow_mul_shiftedLinfDiscrepancy_rpow`, sharp and
  pure-power Lev equivalence `lev_equivalence_sharp` and `lev_equivalence` (`\label{eq:23}`–`\label{eq:24}`),
  and $d \le 1$ source-constant validity `lev_equivalence_paperConst_of_le_one`.
- `Papers/arxiv_2309_01547/ErrataCounterexamples.lean`: two-dimensional non-vacuity witness
  `nonvacuity_2d_witness` and explicit counterexamples `erratum1_noAbs_counterexample` and
  `erratum2_lemma2_counterexample`.
- `Papers/arxiv_2309_01547/DiracKernelBound.lean`: zero-sum signed $4 \times 4$ Dirac kernel
  `diracPts`/`diracWt`/`diracDisc` and uniform $L^1$ bound `integral_Icc_abs_diracDisc_le`
  ($\le 541 / 100$).
- `Papers/arxiv_2309_01547/CounterexampleGrid.lean`: perturbed $M \times M$ grid distribution
  `counter3Dist` and lower bound `linfDiscrepancy_counter3Dist_ge` ($37 Q^2 \le L_\infty[\mathscr{D}]$).
- `Papers/arxiv_2309_01547/LevPaperCounterexample.lean`: uniform shifted $L_1$ bound
  `lpDiscrepancy_one_counter3Dist_shift_le` and counterexample
  `erratum3_levPaperConst_counterexample` refuting $(5/2)^2$ at $d = 2, q = 1$.
