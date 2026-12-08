# A New Centralized Multi-Node Repair Scheme of MSR Codes with Error-Correcting Capability

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Shenghua Li, Maximilien Gadouleau, Jiaojiao Wang, and Dabin Zheng,
*"A New Centralized Multi-Node Repair Scheme of MSR codes with Error-Correcting Capability"*
(`arXiv:2309.15668v1`).

## Formalization Notes

The following mathematical boundary conditions and statement discrepancies in the compiled
source (`MSR_CEM2.tex`, `arXiv:2309.15668v1`) were identified and
accounted for during formalization:

1. **Helper-node subset notation in Section I.A (`MSR_CEM2.tex:152`, `arXiv:2309.15668v1`)**:
   Line 152 writes $\mathcal{R} = [n] \setminus \mathcal{E}, |\mathcal{R}| = d$, whereas in general
   $k + 2e \le d \le n - h$ (line 265) and $\mathcal{R} \subseteq [n] \setminus \mathcal{E}$ with
   $|\mathcal{R}| = d$ (Definition 1, line 289). The formalization models
   $\mathcal{R} \subseteq [n] \setminus \mathcal{E}$ with $|\mathcal{R}| = d$ throughout.

2. **Parameter bounds $1 \le h \le k$ and $h < k + 2e$ in Lemma 1 and Theorem 1
   (`MSR_CEM2.tex:305–332`, `arXiv:2309.15668v1`)**:
   - **Lower bound (Eq. 4) and Lemma 1 require $1 \le h \le k$**: The proof of Theorem 1 invokes
     Lemma 1, which partitions $k - h$ helper nodes together with the $h$ failed
     nodes into an information set of size $k$ and therefore requires $h \le k$ (the standing
     assumption at line 264 states only $h \le r = n - k$, which allows $h > k$ whenever $n > 2k$).
     When $h > k$ (e.g., $(n, k, h, d, e) = (6, 1, 3, 3, 0)$), any single helper node determines the
     entire $(6, 1, l)$ MDS codeword, so $\beta(3, 3, 0) = l$ whereas
     $\frac{d h l}{d - 2e - k + h} = \frac{9}{5} l > l$. This is formalized in
     `Papers.arxiv_2309_15668.counterexample_theorem_bound2_boundary_h_gt_k` with concrete
     non-vacuity witness `Papers.arxiv_2309_15668.exists_mdsArrayCode_fin6_one`
     (`CutSetBound.lean`).
   - **Necessity of uniform per-node downloads (Eq. 7) requires $h < k + 2e$**: In the proof of
     necessity (line 331), for an index $i^* \in \mathcal{R}$ with
     $\beta_{i^*} < \frac{h l}{d - 2e - k + h}$, the proof selects a $(d - 2e - k + h)$-subset
     $\mathcal{J}_2 \subseteq \mathcal{R}$ omitting $i^*$. When $h = k + 2e$ (which occurs whenever
     $e = 0$ and $h = k$, including Example 2 at line 508 with $(n, k, h, d, e) = (6, 2, 2, 4, 0)$),
     we have $d - 2e - k + h = d = |\mathcal{R}|$, so no $d$-subset of $\mathcal{R}$ omits $i^*$.
     Downloading $l$ symbols from each of two helper nodes and $0$ symbols from the remaining two
     helper nodes achieves equality in (4) without uniform $\beta_i$. This is formalized in
     `Papers.arxiv_2309_15668.counterexample_theorem_bound2_boundary_h_eq_k_add_two_e` with
     concrete non-vacuity witness `Papers.arxiv_2309_15668.exists_mdsArrayCode_fin6_two`
     (`CutSetBound.lean`).

3. **Boundary value $\gamma^n = 1$ when $|\mathbb{F}| = n + 1$ in Construction 2
   (`MSR_CEM2.tex:472, 492`, `arXiv:2309.15668v1`)**:
   Construction 2 assumes $|\mathbb{F}| \ge n + 1$ with primitive element $\gamma$, and line 492
   states $\prod_{u=0}^{s-1} \lambda_{i, u} = \gamma^i \neq 1$ for all $i \in [n]$. When
   $|\mathbb{F}| = n + 1$ (such as Example 2 at line 508 with $n = 6$, $\mathbb{F} = \mathbb{F}_7$,
   $\gamma = 3$), the last node satisfies $\gamma^n = \gamma^{|\mathbb{F}| - 1} = 1$, formalized in
   `Papers.arxiv_2309_15668.counterexample_gamma_pow_ne_one_eq_n_add_one`
   (`PermutationBlocks.lean`). Thus $\gamma^i \neq 1$ holds for all $i \in [n]$ if and only if
   $|\mathbb{F}| \ge n + 2$ (`gamma_pow_ne_one`). Crucially, $\gamma^1, \dots, \gamma^n$ remain
   pairwise distinct whenever $|\mathbb{F}| \ge n + 1$ (`gamma_pow_inj`), so Construction 2 remains
   an MDS code (`construction2Code_isMDS`) and Theorem 3 (`theorem_UER2`) remains valid for
   $|\mathbb{F}| \ge n + 1$.

4. **Piecewise index ranges in Eqs. (26)–(27) for $h \ge 3$
   (`MSR_CEM2.tex:635–640, 649–650`, `arXiv:2309.15668v1`)**:
   In the proof of Theorem 3, the piecewise definitions of $B_j$ (Eq. 26) and the projected
   parity-check equation (Eq. 27) reuse the $h = 2$ offsets `[i_p - 1, i_{p+1} - 2]` and
   `[i_h - 1, n - h]` instead of `[i_p - p + 1, i_{p+1} - p - 1]` and `[i_h - h + 1, n - h]`.
   The formalization indexes surviving nodes directly via the order-preserving enumeration
   `availOrderIso E hE : Fin (n - h) ≃o (Set.univ \ E)` (`OptimalAccessMSR.lean`), which matches
   Eq. (25) and Lemma 5 (Eq. 23) uniformly for all $h \ge 1$.

## Source & Attribution

- **Title**: *A New Centralized Multi-Node Repair Scheme of MSR codes with Error-Correcting Capability*
- **Author(s)**: Shenghua Li, Maximilien Gadouleau, Jiaojiao Wang, Dabin Zheng
- **Copyright**: Copyright © 2023 Shenghua Li, Maximilien Gadouleau, Jiaojiao Wang, Dabin Zheng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.15668 (`arXiv:2309.15668v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, constructions, lemmas, propositions, theorems, corollaries, examples, and
boundary counterexamples from `arXiv:2309.15668v1` are formalized inside
`namespace Papers.arxiv_2309_15668` on top of canonical array-code and linear-algebra carriers
(`TauCeti.LinearArrayCode`, `TauCeti.IsMDSArrayCode`, `TauCeti.arrayCheckedBy`,
`Matrix.vandermonde`, `IsPrimitiveRoot`, `GaloisField`). Every result is proved unconditionally
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and
zero custom axioms. Minor boundary conditions and statement discrepancies identified in the source
preprint are documented with formalized counterexamples and non-vacuity witnesses in
`## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2309_15668/`](Papers/arxiv_2309_15668/): Root umbrella re-exporting all five
  modules below.
- [`Papers/arxiv-2309.15668/Basic.lean`](Papers/arxiv_2309_15668/Basic.lean): $s$-ary sub-packetization coordinates
  `SubpacketCoord n s`, digit replacements `replaceDigit` / `replaceDigits`, UER multi-node repair
  `HasUERMultiNodeRepair` and coordinate-access repair `HasUERCoordinateAccessRepair`, UER
  $(h, d)$-optimal repair/access properties (`HasUEROptimalRepairProperty`,
  `HasUEROptimalAccessProperty`), minimax repair bandwidths `uerPairRepairBandwidth` and
  `uerRepairBandwidth` (Eq. 3), Definition 1 (`CentralizedRepairScheme`, Eq. 6), unique MDS error
  decoding `mds_unique_of_error_le`, and scheme soundness
  (`CentralizedRepairScheme.hasUERMultiNodeRepair`).
- [`Papers/arxiv-2309.15668/CutSetBound.lean`](Papers/arxiv_2309_15668/CutSetBound.lean): Unconditional proof of Lemma 1
  (`lemma_WDLT`), double-counting inequality `subset_sum_cutSet_bound_and_eq_iff`, Theorem 1
  (`theorem_bound2`, `theorem_bound2_rat`, `uerPairRepairBandwidth_cutSet_bound`,
  `uerRepairBandwidth_cutSet_bound`, `uerRepairBandwidth_cutSet_bound_rat`,
  `HasUEROptimalRepairProperty.uerRepairBandwidth_eq`, `theorem_bound2_eq_iff`, Eqs. 4 and 7),
  boundary counterexamples `counterexample_theorem_bound2_boundary_h_eq_k_add_two_e` and
  `counterexample_theorem_bound2_boundary_h_gt_k`, and concrete non-vacuity MDS array code
  witnesses (`exists_mdsArrayCode_fin6_one`, `exists_mdsArrayCode_fin6_two`).
- [`Papers/arxiv-2309.15668/DiagonalMSR.lean`](Papers/arxiv_2309_15668/DiagonalMSR.lean): Block-Vandermonde parity-check
  codes (`blockVandermondeMatrix`, `blockVandermondeCode`, Eqs. 9–10), unconditional proof of
  Lemma 2 (`lemma_Ven`) via multivariate polynomial Vandermonde determinants and adjugates,
  Construction 1 (`construction1Matrix`, `construction1Code`, Eqs. 11–12), MDS verification
  `construction1Code_isMDS`, Theorem 2 (`theorem_orp2`, Eqs. 13–14), Corollary 1
  (`corollary_construction1_access`, linked directly to Construction 1's UER repair scheme), and
  Example 1 (`example1_optimal_repair` on $(11, 3, 2^{11})$ over $\mathbb{F}_{23}$).
- [`Papers/arxiv-2309.15668/PermutationBlocks.lean`](Papers/arxiv_2309_15668/PermutationBlocks.lean): General weighted
  cyclic-shift permutation operators `shiftMulMatrix`, cyclic product coefficients `shiftBeta`
  (Eq. 17), Proposition 1 (`prop_Pbj2`, Appendix A) proved for arbitrary $h \ge 1$, Construction 2
  parity-check code (`construction2Matrix`, `construction2Code`, Eqs. 15–16), primitive-root power
  properties (`gamma_pow_ne_zero`, `gamma_pow_ne_one`, `counterexample_gamma_pow_ne_one_eq_n_add_one`,
  `gamma_pow_inj`), zero-sum hyperplane $\Gamma(h, s)$ (`zeroSumHyperplane`, Eq. 19), and Lemma 3
  (`lemma_lmAs`, Eq. 20).
- [`Papers/arxiv-2309.15668/OptimalAccessMSR.lean`](Papers/arxiv_2309_15668/OptimalAccessMSR.lean): MDS property of
  Construction 2 (`construction2Code_isMDS`), coordinate-insertion maps `insertFailedDigits`,
  Lemma 4 (`lemma_acph`, Eq. 21), Lemma 5 (`lemma_lnoh`, Eq. 23), Proposition 1 specialized to the
  projected shift matrices (`prop_Pbj2_projShiftMatrix`), projected $(n - h, d - 2e, s^{n-h})$ MDS
  sub-code (`projSubCode`, Eqs. 25–27), Theorem 3 (`theorem_UER2`), Example 2
  (`example2_optimal_access` on $(6, 2, 2^6)$ over $\mathbb{F}_7$), and Example 3
  (`example3_optimal_access` on $(15, 4, 2^{15})$ over $\mathbb{F}_{2^4}$).
