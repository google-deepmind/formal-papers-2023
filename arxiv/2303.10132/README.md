# Variational Principle for Neutralized Bowen Topological Entropy on Subsets of Non-Autonomous Dynamical Systems

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Javad Nazarian Sarkooh, Azam Ehsani, Zeynal Pashaei, and Roghayeh Abdi,
*"Variational principle for neutralized Bowen topological entropy on subsets of non-autonomous
dynamical systems"* (`arXiv:2303.10132v1`).

All theorems in this formalization are proved in Lean 4 under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies encountered when formalizing
`main.tex` (`arXiv:2303.10132v1`), along with compiling Lean 4
counterexamples and amended theorems in `namespace Papers.arxiv_2303_10132`.

### 1. Proposition 2.3, Item 1 (`main.tex` lines 202–203 and proof at line 213)

- **Source statement (`arXiv:2303.10132v1`)**: Proposition 2.3 item 1 states that on a compact
  metric space $X$, the neutralized Bowen topological entropy $h_{\mathrm{top}}^{NB}(f_{1,\infty}, Z)$
  is independent of the choice of compatible metrics on $X$. In the proof (`main.tex` line 213),
  given compatible metrics $d_1, d_2$, scales $0 < \delta < \varepsilon$, and an integer $n \ge 1$,
  an integer $n_0 \ge n$ is chosen such that
  $$d_1(x, y) < e^{-n_0 \delta} \implies d_2(x, y) < e^{-n \varepsilon},$$
  from which $M_{f_{1,\infty}}^{d_2}(n, \alpha, \varepsilon, Z) \le M_{f_{1,\infty}}^{d_1}(n_0, \alpha, \delta, Z)$
  is deduced.
- **Note**: Because admissible Carathéodory covers in
  $M_{f_{1,\infty}}^{d_1}(n_0, \alpha, \delta, Z)$ consist of neutralized Bowen balls of arbitrary
  orders $m \ge n_0$, matching the summand weights $e^{-\alpha m}$ requires
  $d_1(x, y) < e^{-m \delta} \implies d_2(x, y) < e^{-m \varepsilon}$ simultaneously for every
  $m \ge n_0$, rather than comparing $e^{-n_0 \delta}$ against $e^{-n \varepsilon}$ for a single
  fixed $n$. Without a polynomial (Hölder) comparison between $d_1$ and $d_2$, topologically
  equivalent metrics on a compact space can assign different neutralized Bowen topological entropies.
- **Counterexample (`Papers/arxiv_2303_10132/BasicProperties.lean`)**: Let $X = \{0, 1\}^{\mathbb{N}}$
  (`ℕ → Bool`) with the constant identity dynamical system $f_k = \mathrm{id}_X$ and compact
  forward-invariant subset $Z = X$. Equip $X$ with the dyadic ultrametric
  $$d_1(x, y) = 2^{-\mathrm{firstDiff}(x, y)} \quad (x \neq y)$$
  (`dyadicCantorMetric`) and the harmonic ultrametric
  $$d_2(x, y) = \frac{1}{\mathrm{firstDiff}(x, y) + 1} \quad (x \neq y)$$
  (`harmonicCantorMetric`). Both metrics induce the exact product topology on $X$
  (`dyadicCantorMetric_topology_eq`, `harmonicCantorMetric_topology_eq`), yet
  $$h_{\mathrm{top}}^{NB}(f_{1,\infty}, d_1, X) = 0 \quad\text{and}\quad h_{\mathrm{top}}^{NB}(f_{1,\infty}, d_2, X) = \infty$$
  (`neutralizedBowenEntropy_dyadicCantorMetric_id_univ`,
  `neutralizedBowenEntropy_harmonicCantorMetric_id_univ`,
  `compatible_metrics_neutralizedBowenEntropy_ne`,
  `not_forall_neutralizedBowenEntropy_eq_of_compatible_metrics`).
- **Amended statement (`Papers/arxiv_2303_10132/BasicProperties.lean`)**: Whenever
  $d_2(x, y) \le C\, d_1(x, y)^{\gamma}$ for constants $C > 0$ and $\gamma > 0$, one has
  $h_{\mathrm{top}}^{NB}(f_{1,\infty}, d_2, Z) \le h_{\mathrm{top}}^{NB}(f_{1,\infty}, d_1, Z)$
  (`neutralizedBowenEntropy_le_of_holder_dist`). In particular, $h_{\mathrm{top}}^{NB}(f_{1,\infty}, Z)$
  is invariant under bi-Hölder equivalence (`neutralizedBowenEntropy_eq_of_biHolder_dist`) and
  bi-Lipschitz equivalence (`neutralizedBowenEntropy_eq_of_biLipschitz_dist`) of metrics.

### 2. Lemma 3.1 (`main.tex` lines 319–322) and Theorem 3.2 Proof (`main.tex` line 345)

- **Source statement (`arXiv:2303.10132v1`)**: Lemma 3.1 states that for a family of open balls
  $\{B(x_i, r)\}_{i \in I}$ of radius $r > 0$ in a compact metric space $(X, d)$ with overlap
  index sets $I(i) := \{j \in I : B(x_i, r) \cap B(x_j, r) \neq \emptyset\}$, there exists a finite
  subset $J \subset I$ such that for any $i, j \in J$ with $i \neq j$,
  $$I(i) \cap I(j) \neq \emptyset$$
  and $\bigcup_{i \in I} B(x_i, r) \subseteq \bigcup_{j \in J} B(x_j, 5r)$. The same condition
  $I_m^t(i) \cap I_m^t(j) \neq \emptyset$ is repeated at `main.tex` line 345 in the proof of
  Theorem 3.2.
- **Note**: The relation $I(i) \cap I(j) \neq \emptyset$ is a typographical
  inversion of the pairwise disjointness relation $I(i) \cap I(j) = \emptyset$ from T. Wang
  (*Discrete Contin. Dyn. Syst.* 27 (2021), Lemma 6.3). Indeed, the proof of Theorem 3.2 uses
  pairwise disjointness immediately afterward at `main.tex` line 350 to bound
  $\sum_{j \in J} \sum_{i \in I_m^t(j)} c_i \le \sum_{i \in I_m^t} c_i$.
- **Counterexample (`Papers/arxiv_2303_10132/VitaliCovering.lean`)**: On the compact connected metric
  interval $X = [0, 20] \subset \mathbb{R}$ with radius $r = 1$ and two centers $x_0 = 0$, $x_1 = 20$
  (`vitaliCounterexampleCenters`), covering $B(0, 1) \cup B(20, 1)$ by $5r$-balls forces
  $J = \{0, 1\}$, for which $I(0) \cap I(1) = \emptyset$
  (`ballOverlapIndexSet_vitaliCounterexampleCenters_inter_eq_empty`,
  `vitali_nonempty_inter_counterexample`, `not_forall_vitali_nonempty_inter_cover_five_mul`).
- **Amended statement (`Papers/arxiv_2303_10132/VitaliCovering.lean`)**: For every family
  $\{B(x_i, r)\}_{i \in I}$ of open balls of radius $r > 0$ in a compact pseudometric space $X$,
  there exists a finite subset $J \subseteq I$ such that $I(i) \cap I(j) = \emptyset$ for all
  $i, j \in J$ with $i \neq j$ and $\bigcup_{i \in I} B(x_i, r) \subseteq \bigcup_{j \in J} B(x_j, 5r)$
  (`exists_finset_pairwiseDisjoint_ballOverlapIndexSet_cover_five_mul`, and subset-indexed
  `exists_finset_subset_pairwiseDisjoint_ballOverlapIndexSetOn_cover_five_mul`).

### 3. Remark 2.5 (`main.tex` line 264)

- **Remark 2.5 (`main.tex` line 264)**: The text remarks that
  $\underline{h}_\mu^{NBK}(f_{1,\infty}, \varepsilon, x)$ is "integrable" because it is Borel
  measurable. Since $\underline{h}_\mu^{NBK}(f_{1,\infty}, \varepsilon, x)$ takes values in
  $[0, \infty]$ (`ℝ≥0∞`) and is Borel measurable (`measurable_lowerNeutralizedBrinKatokPointwise`),
  its Lebesgue integral $\int \underline{h}_\mu^{NBK}(f_{1,\infty}, \varepsilon, x)\,d\mu$ is
  unconditionally well-defined in $[0, \infty]$ (`ℝ≥0∞`, possibly equal to $\infty$ rather than
  finite $L^1$-integrable).

## Source & Attribution

- **Title**: *Variational principle for neutralized Bowen topological entropy on subsets of non-autonomous dynamical systems*
- **Author(s)**: Javad Nazarian Sarkooh, Azam Ehsani, Zeynal Pashaei, Roghayeh Abdi
- **Copyright**: Copyright © 2023 Javad Nazarian Sarkooh, Azam Ehsani, Zeynal Pashaei, Roghayeh Abdi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.10132 (`arXiv:2303.10132v1`); arXiv `math.DS` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

For a non-autonomous discrete-time dynamical system $(X, f_{1,\infty})$ given by a sequence of
continuous self-maps $f_k : X \to X$ on a compact metric space $(X, d)$, the neutralized Bowen
open ball of order $n$ and scale $\varepsilon > 0$ centered at $x \in X$ is
$$B_n(x, e^{-n\varepsilon}) = \{y \in X : d(f_0^j(x), f_0^j(y)) < e^{-n\varepsilon} \text{ for all } 0 \le j < n\}.$$
Replacing classical Bowen open balls $B_n(x, \varepsilon)$ with neutralized Bowen open balls
$B_n(x, e^{-n\varepsilon})$ yields four dynamical entropy invariants:

1. **Neutralized Bowen topological entropy** $h_{\mathrm{top}}^{NB}(f_{1,\infty}, Z)$ of a subset
   $Z \subseteq X$, defined via Carathéodory dimension characteristics as $\varepsilon \to 0^+$.
2. **Neutralized weighted Bowen topological entropy** $h_{\mathrm{top}}^{NWB}(f_{1,\infty}, Z)$
   of $Z \subseteq X$, defined via weighted covers $\sum_i c_i \mathbf{1}_{B_{n_i}(x_i, e^{-n_i \varepsilon})} \ge \mathbf{1}_Z$.
3. **Lower neutralized Brin–Katok local entropy** $\underline{h}_\mu^{NBK}(f_{1,\infty}, \varepsilon)$
   of a Borel probability measure $\mu \in \mathcal{M}(X)$, obtained by integrating
   $\underline{h}_\mu^{NBK}(f_{1,\infty}, \varepsilon, x) = \liminf_{n \to \infty} \frac{-\log \mu(B_n(x, e^{-n\varepsilon}))}{n}$.
4. **Neutralized Katok entropy** $h_\mu^{NK}(f_{1,\infty}, \varepsilon)$ of $\mu \in \mathcal{M}(X)$,
   defined via Carathéodory coverings of subsets of $\mu$-measure $> 1 - \delta$ as $\delta \to 0^+$.

The main variational principle (Theorem A) proves that for every non-empty compact subset
$Z \subseteq X$,
$$h_{\mathrm{top}}^{NB}(f_{1,\infty}, Z) = h_{\mathrm{top}}^{NWB}(f_{1,\infty}, Z)
= \lim_{\varepsilon \to 0^+} \sup_{\substack{\mu \in \mathcal{M}(X) \\ \mu(Z) = 1}} \underline{h}_\mu^{NBK}(f_{1,\infty}, \varepsilon)
= \lim_{\varepsilon \to 0^+} \sup_{\substack{\mu \in \mathcal{M}(X) \\ \mu(Z) = 1}} h_\mu^{NK}(f_{1,\infty}, \varepsilon),$$
and Corollary B specializes this identity to an autonomous continuous map $T : X \to X$.

## Section-to-Module Mapping

All public Lean declarations live in `namespace Papers.arxiv_2303_10132` and are re-exported
from [`Papers/arxiv_2303_10132/`](Papers/arxiv_2303_10132/).

| Source (`arXiv:2303.10132v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 2 preamble ($f_i^n$, forward invariance) | `Papers/arxiv_2303_10132/Defs.lean` | `nonautonIter`, `nonautonIter_add`, `IsNonautonForwardInvariant` |
| Subsection 2.1, Definition 2.1 ($d_{i,n}$, $B_n(x, e^{-n\varepsilon})$, $h_{\mathrm{top}}^{NB}$) | `Papers/arxiv_2303_10132/Defs.lean` | `nonautonBowenDist`, `nonautonBowenBall`, `neutralizedBowenBallAt`, `neutralizedBowenBall`, `neutralizedBowenPremeasure`, `neutralizedBowenMeasure`, `neutralizedBowenScaleEntropy`, `neutralizedBowenEntropy` |
| Subsection 2.1, Remark 2.2 ($h_{\mathrm{top}}^B \le h_{\mathrm{top}}^{NB}$) | `Papers/arxiv_2303_10132/BasicProperties.lean` | `nonautonBowenScaleEntropy_le_neutralizedBowenScaleEntropy`, `nonautonBowenEntropy_le_neutralizedBowenEntropy`, `bowenTopEntropy_le_neutralizedBowenEntropy_const` |
| Subsection 2.1, Proposition 2.3 (metric dependence, subset monotonicity, countable/finite unions) | `Papers/arxiv_2303_10132/Defs.lean`, `Papers/arxiv_2303_10132/BasicProperties.lean` | `neutralizedBowenEntropy_mono_subset`, `neutralizedBowenEntropy_le_of_holder_dist`, `neutralizedBowenEntropy_eq_of_biHolder_dist`, `compatible_metrics_neutralizedBowenEntropy_ne`, `neutralizedBowenScaleEntropy_iUnion`, `neutralizedBowenEntropy_union`, `neutralizedBowenEntropy_biUnion_finset` |
| Subsection 2.2, Definition 2.4 ($\mathcal{W}_{f_{1,\infty}}$, $h_{\mathrm{top}}^{NWB}$) | `Papers/arxiv_2303_10132/Defs.lean` | `neutralizedWeightedPremeasureFun`, `neutralizedWeightedPremeasure`, `neutralizedWeightedMeasure`, `neutralizedWeightedScaleEntropy`, `neutralizedWeightedEntropy` |
| Subsection 2.3, Remark 2.5 ($\underline{h}_\mu^{NBK}$, measurability) | `Papers/arxiv_2303_10132/Defs.lean` | `lowerNeutralizedBrinKatokPointwise`, `lowerNeutralizedBrinKatokScaleEntropy`, `lowerNeutralizedBrinKatokEntropy`, `isOpen_setOf_lt_measure_neutralizedBowenBall`, `measurable_lowerNeutralizedBrinKatokPointwise` |
| Subsection 2.4 ($\Lambda_{f_{1,\infty}}$, $h_\mu^{NK}$) | `Papers/arxiv_2303_10132/Defs.lean` | `neutralizedKatokPremeasure`, `neutralizedKatokMeasure`, `neutralizedKatokDeltaEntropy`, `neutralizedKatokScaleEntropy`, `neutralizedKatokEntropy` |
| Subsection 2.4, Proposition 2.6 ($\underline{h}_\mu^{NBK}(\varepsilon/2) \le h_\mu^{NK}(\varepsilon)$) | `Papers/arxiv_2303_10132/BasicProperties.lean` | `lowerNeutralizedBrinKatokScaleEntropy_half_le_neutralizedKatokScaleEntropy`, `lowerNeutralizedBrinKatokEntropy_le_neutralizedKatokEntropy` |
| Section 3, Lemma 3.1 (Vitali $5r$ covering lemma) | `Papers/arxiv_2303_10132/VitaliCovering.lean` | `ballOverlapIndexSet`, `ballOverlapIndexSetOn`, `exists_finset_pairwiseDisjoint_ballOverlapIndexSet_cover_five_mul`, `vitali_nonempty_inter_counterexample` |
| Section 3, Theorem 3.2 ($h_{\mathrm{top}}^{NB} = h_{\mathrm{top}}^{NWB}$) | `Papers/arxiv_2303_10132/WeightedEquivalence.lean` | `exists_nat_neutralizedBowenPremeasure_le_neutralizedWeightedPremeasure`, `neutralizedBowenScaleEntropy_half_le_neutralizedWeightedScaleEntropy`, `neutralizedBowenEntropy_eq_neutralizedWeightedEntropy` |
| Section 3, Lemma 3.3 (Dynamical Frostman's lemma) | `Papers/arxiv_2303_10132/DynamicalFrostman.lean` | `neutralizedWeightedPremeasureFun_const_mul`, `neutralizedWeightedPremeasureFun_add_le`, `neutralizedWeightedPremeasure_lt_top_of_isCompact`, `exists_probabilityMeasure_neutralizedBowenBall_le_of_weightedPremeasure_pos`, `exists_probabilityMeasure_neutralizedBowenBall_le_div_toReal` |
| Section 1 & Section 3, Theorem A, Corollary B, and Remark 3.4 | `Papers/arxiv_2303_10132/VariationalPrinciple.lean`, `Papers/arxiv_2303_10132/Defs.lean` | `variational_principle_neutralizedBowenEntropy`, `tendsto_variational_principle_neutralizedBowenEntropy`, `variational_principle_neutralizedBowenEntropy_const`, `tendsto_variational_principle_neutralizedBowenEntropy_const`, `fullBinaryShift_variational_pos`, `lowerNeutralizedBrinKatokEntropy_eq_biInf`, `neutralizedKatokEntropy_eq_biInf` |

## Building

```bash
lake build
```
