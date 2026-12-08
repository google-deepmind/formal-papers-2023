# Entropy of Local Homeomorphisms With Applications to Infinite Alphabet Shift Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Daniel Gonçalves, Danilo Royer, and Felipe Augusto Tasca,
*Entropy of local homeomorphisms with applications to infinite alphabet shift spaces*
(`arXiv:2301.09238`).

## Formalization Notes

Every item below refers strictly to the compiled text of `main.tex`
(`arXiv:2301.09238`, Daniel Gonçalves, Danilo Royer, and Felipe Augusto Tasca, *Entropy of local
homeomorphisms with applications to infinite alphabet shift spaces*, *Int. Math. Res. Not.* 2023,
DOI `10.1093/imrn/rnad205`), accompanied by a compiling Lean 4 counterexample on canonical carriers
satisfying all standing assumptions of the paper and a proof of the amended statement.

---

### 1. Example 3.3 (`main.tex:262`): 1-Based vs 0-Based Cylinder Indexing

- **Source location**: Section 3, Example 3.3 (`main.tex:262`).
- **Note**: The example sets $X = \prod_{n=0}^{\infty} \{0, 1\}$, defines
  $[0^n] = \{(x_j)_j \in X : x_j = 0 \text{ for each } 1 \le j \le n\}$ and
  $\mathrm{Dom}(\sigma^n) = [0^{3n}]$ with $\sigma^n((x_i)_i) = (x_{i+3n})_i$, and takes
  $x = 000111\dots$. Under literal $1$-based bounds $1 \le j \le 3$, coordinate $x_0$ is left
  unconstrained on $[0^3]$, so $\sigma$ fails to be injective on $[0^3]$ (sending $(0,0,0,0,\dots)$
  and $(1,0,0,0,\dots)$ to the same sequence) and is not a homeomorphism $[0^3] \to X$;
  furthermore, $x = 000111\dots$ has $x_3 = 1$, placing it outside $\{x : \forall j \in \{1, 2, 3\},\; x_j = 0\}$.
- **Lean counterexample**: `Papers.arxiv_2301_09238.siri_oneBased_not_injective_and_witness_outside`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2301_09238/ErrataCounterexamples.lean)) constructs the literal $1$-based
  cylinder on `ℕ → Bool` and proves both non-injectivity of `shift3` and `xWitness ∉ cyl1Based`.
- **Amended formalization**: `Papers.arxiv_2301_09238.cantorBlockShift` and
  `Papers.arxiv_2301_09238.cantorBlockShift_dynDist_two_not_triangle`
  ([`FactorAndRestriction.lean`](Papers/arxiv_2301_09238/FactorAndRestriction.lean)) use $0$-based indexing
  $[0^n] = \{x \in \mathbb{N} \to \mathrm{Bool} \mid \forall j < n,\; x_j = \mathrm{false}\}$,
  making $\sigma$ a clopen homeomorphism $[0^3] \to X$ and establishing
  $d_2(x, y) = 1 > \tfrac{1}{4} + \tfrac{1}{4} = d_2(x, z) + d_2(z, y)$.

---

### 2. Proposition 3.13(2) (`main.tex:393`): Empty Next-Iterate Domain

- **Source location**: Section 3, Proposition 3.13, Item 2 (`main.tex:393`).
- **Note**: In the proof of Item 2, starting from $x \in K \cap \overline{\mathrm{Dom}(\sigma^{n-1})}$,
  the text chooses points $x_m \in K \cap \mathrm{Dom}(\sigma^n)$ such that $d_n(x, x_m) \le \frac{1}{m}$.
  However, $x \in K \cap \overline{\mathrm{Dom}(\sigma^{n-1})}$ only guarantees approximating points
  in the open set $K \cap \mathrm{Dom}(\sigma^{n-1})$; the next-iterate domain $\mathrm{Dom}(\sigma^n)$
  can be empty while $K \cap \overline{\mathrm{Dom}(\sigma^{n-1})}$ is nonempty.
- **Lean counterexample**: `Papers.arxiv_2301_09238.compactOpenProp_iterDom_next_empty`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2301_09238/ErrataCounterexamples.lean)) constructs a Deaconu–Renault map on
  `Set.Icc (0 : ℝ) 1` translating `(0, 1/2)` onto `(1/2, 1)` with compact open `K = Set.univ` and
  `n = 2`, showing `0 ∈ K ∩ closure (S.iterDom 1)` while `K ∩ S.iterDom 2 = ∅`.
- **Amended formalization**: `Papers.arxiv_2301_09238.DR.spanCard_inter_closure_le_iterDom`
  ([`MetricEntropy.lean`](Papers/arxiv_2301_09238/MetricEntropy.lean)) selects approximating points in
  $K \cap \mathrm{Dom}(\sigma^{n-1})$ for $n \ge 1$, proving the stated inequality verbatim.

---

### 3. Lemma 6.5(3) (`main.tex:730–732`): Shifted Preimage Cover Index

- **Source location**: Section 6, Lemma 6.5, Item 3 (`main.tex:730–732`).
- **Note**: Because the paper sets $\mathbb{N} = \{1, 2, \dots\}$ (`main.tex:191`) and defines
  $\beta_m = \beta \vee \sigma^{-1}(\beta) \vee \dots \vee \sigma^{-m}(\beta)$, the right-hand
  factor $\sigma^{-n-1}(\alpha)_m$ in the proof's identity
  $\alpha_{n+m} = \alpha_n \vee \sigma^{-n-1}(\alpha)_m$ equals
  $\sigma^{-n-1}(\alpha) \vee \dots \vee \sigma^{-n-m-1}(\alpha)$ (indexing up to $n + m + 1$
  rather than $n + m$).
- **Lean counterexample**: `Papers.arxiv_2301_09238.lemma02_shifted_dynCover_mismatch`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2301_09238/ErrataCounterexamples.lean)) shows on the full $2$-petal rose
  shift at $n = 1, m = 1$ with basic $1$-edge cylinder cover $\alpha$ of $Y = X$ that
  $N(\alpha_2, Y_2) = 8$, whereas
  $N(\alpha_1 \vee \sigma^{-2}(\alpha)_1, Y_2) = 16$, so
  $\alpha_{1+1} \neq \alpha_1 \vee \sigma^{-1-1}(\alpha)_1$.
- **Amended formalization**: `Papers.arxiv_2301_09238.DR.subcoverMincard_dynCover_add_le`
  ([`CoverEntropy.lean`](Papers/arxiv_2301_09238/CoverEntropy.lean)) decomposes along $\alpha_n \vee \sigma^{-n}(\alpha)_m$,
  which refines $\alpha_{m+n}$ on $Y_{m+n} = Y_n \cap \sigma^{-n}(Y_m)$ and proves
  $N(\alpha_{m+n}, Y_{m+n}) \le N(\alpha_n, Y_n) N(\alpha_m, Y_m)$ for all $m, n$.

---

### 4. Theorem 7.21 (`main.tex:1313–1358`): Finite Subgraphs with Sinks

- **Source location**: Section 7.3, Theorem 7.21, Claims 1–2 (`main.tex:1313–1358`).
- **Note**: Even when $E$ is a finite or row-finite graph without sinks, an arbitrary finite
  subgraph $H \subseteq E$ can have sinks. In that case, a finite path $\xi$ in $H$ ending at a sink
  of $H$ can have nonempty cylinder $C_\xi$ in $X_E$ while its infinite-path cylinder $D_\xi$ in
  $X_H$ is empty, violating Claim 1's dichotomy and Claim 2's identity
  $N(\gamma_n, K_n) = N(\alpha_n, (X_H)_n)$.
- **Lean counterexample**: `Papers.arxiv_2301_09238.subgraph_supremum_sink_counterexample`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2301_09238/ErrataCounterexamples.lean)), re-exporting
  `Papers.arxiv_2301_09238.GraphShift.sinkSubgraph_counterexample`
  ([`GraphSubgraphEntropy.lean`](Papers/arxiv_2301_09238/GraphSubgraphEntropy.lean)), constructs a `2`-vertex finite
  sink-free graph `G` and finite subgraph `H` with sink edge `e1`, proving `G.edgeCylinder [e1.1]`
  is nonempty, no infinite path in `H` starts with `e1`, and the corresponding minimal subcover
  cardinalities differ (`2 ≠ 1`).
- **Amended formalization**: `Papers.arxiv_2301_09238.GraphShift.topologicalEntropy_eq_iSup_subgraph`
  ([`GraphSubgraphEntropy.lean`](Papers/arxiv_2301_09238/GraphSubgraphEntropy.lean)) prunes $H$ to its backward-closed
  sink-free core `Subgraph.core H` and bounds finite-path lengths by decomposing paths into a core
  prefix plus a sink-component tail of length $< |V(H)|$, proving Theorem 7.21 cleanly under the
  standing hypotheses.

---

### 5. Example 7.23 (`main.tex:1441–1442`): Finite Subgraph Entropies of the Two-Way Ladder

- **Source location**: Section 7.3, Example 7.23 (`main.tex:1441–1442`).
- **Note**: For the exhausting finite subgraphs $H_m$ ($V(H_m) = \{v_0, \dots, v_m\}$,
  $E(H_m) = \{e_1, f_1, \dots, e_m, f_m\}$) of the two-way infinite ladder graph, the example writes
  $(2m - 2)2^{n-2} \le |\mathfrak{p}^n| \le 2m \cdot 2^n$ and concludes $h(\sigma_{H_m}) = \log 2$
  for every $m \ge 1$. Because the boundary vertices $v_0$ and $v_m$ have out-degree $1$ in $H_m$,
  each $H_m$ has adjacency spectral radius $2\cos\!\left(\frac{\pi}{m+2}\right) < 2$, so
  $h(\sigma_{H_m}) = \log\!\left(2\cos\!\left(\frac{\pi}{m+2}\right)\right) < \log 2$ for every
  $m \ge 1$ (in particular $h(\sigma_{H_1}) = 0 \ne \log 2$).
- **Lean counterexample**: `Papers.arxiv_2301_09238.GraphShift.twoWayLadderSub_one_entropy_eq_zero`
  ([`GraphExamplesEntropy.lean`](Papers/arxiv_2301_09238/GraphExamplesEntropy.lean)) verifies $h(\sigma_{H_1}) = 0 \ne \log 2$,
  and `Papers.arxiv_2301_09238.twoWayLadderSub_entropy_lt_log_two`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2301_09238/ErrataCounterexamples.lean)) proves
  $h(\sigma_{H_m}) < \log 2$ for every $m \ge 1$.
- **Amended formalization**: `Papers.arxiv_2301_09238.GraphShift.twoWayLadderSub_subgraphTopologicalEntropy`
  establishes $h(\sigma_{H_m}) = \log(2\cos(\pi / (m + 2)))$ for all $m \ge 1$, and taking the
  supremum as $m \to \infty$ yields the final conclusion $h(\sigma) = \log 2$ in
  `Papers.arxiv_2301_09238.GraphShift.twoWayLadderGraph_entropy_eq_log_two`
  ([`GraphExamplesEntropy.lean`](Papers/arxiv_2301_09238/GraphExamplesEntropy.lean)).

---

### 6. Section 7.4 (`main.tex:1612–1613`): Boundary Point in $D_{(r(e), r(e)), F}$ of the Renewal Shift

- **Source location**: Section 7.4 (*The entropy of the Renewal shift*), `main.tex:1612–1613`.
- **Note**: In the Renewal shift ultragraph, $r(e) = \{v_i : i \in \mathbb{N}\}$ is a minimal
  infinite emitter, so the length-$0$ finite boundary point $(r(e), r(e))$ lies in both
  $D_{(r(e), r(e)), F}$ and $D_{(r(e), r(e)), F \cup \{f_{m+1}\}}$. Consequently:
  1. $D_{(r(e), r(e)), F} = \{(r(e), r(e))\} \cup \bigcup_{i = m + 1}^\infty D_{f_i} \neq \bigcup_{i = m + 1}^\infty D_{f_i}$;
  2. since $(r(e), r(e)) \notin \mathrm{Dom}(\sigma)$,
     $\sigma^{-1}(D_{(r(e), r(e)), F}) = \left(\bigcup_{i = m + 2}^\infty D_{f_i}\right) \cup D_{e, F} = (D_{(r(e), r(e)), F \cup \{f_{m+1}\}} \setminus \{(r(e), r(e))\}) \cup D_{e, F} \neq D_{(r(e), r(e)), F \cup \{f_{m+1}\}} \cup D_{e, F}$.
- **Lean counterexample**: `Papers.arxiv_2301_09238.renewalZeroPiece_not_union_edgeCylinders_and_not_mem_dom`
  ([`ErrataCounterexamples.lean`](Papers/arxiv_2301_09238/ErrataCounterexamples.lean)) proves that `renewalZeroPoint` lies in
  `renewalZeroPiece m` and `renewalZeroPiece (m + 1)`, lies outside `renewalShiftMap.dom` and
  `renewalShiftMap.iterPreimage 1 (renewalZeroPiece m)`, and lies in no $1$-edge cylinder $D_{f_i}$.
- **Amended formalization**: `Papers.arxiv_2301_09238.renewal_subcoverMincard_dynCover` and
  `Papers.arxiv_2301_09238.renewal_topologicalEntropy` ([`RenewalEntropy.lean`](Papers/arxiv_2301_09238/RenewalEntropy.lean))
  note that every dynamical subset $X_n = \mathrm{Dom}(\sigma^n)$ ($n \ge 1$) excludes
  `renewalZeroPoint`, so $N(\alpha^m_n, X_n) = 2^n |\alpha^m|$ and $h(\sigma) = \log 2$ remain
  unchanged.

## Source & Attribution

- **Title**: *Entropy of Local Homeomorphisms With Applications to Infinite Alphabet Shift Spaces*
- **Author(s)**: Daniel Gonçalves, Danilo Royer, Felipe Augusto Tasca
- **Copyright**: Copyright © 2023 Daniel Gonçalves, Danilo Royer, Felipe Augusto Tasca (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.09238 (`arXiv:2301.09238v1`); DOI: https://doi.org/10.1093/imrn/rnad205; International Mathematics Research Notices
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All definitions, propositions, lemmas, theorems, corollaries, and examples from Sections 2–7 of
  `main.tex` (`arXiv:2301.09238`) are proved **under standard Lean
  axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external
  axioms.
- Every paper-specific declaration is isolated inside `namespace Papers.arxiv_2301_09238` and
  stated directly on canonical shared mathematical carriers from `Mathlib`, `TauCeti`, and
  `PaperLib`.
- Minor proof/statement discrepancies identified during formalization are documented with compiling
  Lean counterexamples and sharp amended statements in
  `## Formalization Notes` and [`ErrataCounterexamples.lean`](Papers/arxiv_2301_09238/ErrataCounterexamples.lean).

## Shared Foundations Imported

- `PaperLib.Dynamics.DeaconuRenault.Basic`: `Dynamics.DeaconuRenaultMap`, iterated domains
  `iterDom` and preimages `iterPreimage`, conjugacies `Dynamics.IsConjugacy`, factor maps
  `Dynamics.IsFactorMap`, invariant subsets `IsInvariant`, and restrictions `restrict`.
- `PaperLib.Dynamics.DeaconuRenault.Ultragraph`, `PaperLib.Dynamics.DeaconuRenault.Shift`,
  `PaperLib.Dynamics.DeaconuRenault.DirectedGraph`: countable ultragraphs, set algebra,
  Condition (RFUM), shift space topology and ultrametrics `ultragraphMetricSpace`, shift DR system
  `shiftMap`, directed graphs, finite subgraphs `Subgraph`, standard edge-shift ultrametric
  `stdEdgeMetricSpace`, and Gurevich metric `gurevichMetricSpace`.
- `PaperLib.Dynamics.TopologicalEntropy.OpenCover`: cover joins `Dynamics.coverJoin`,
  minimal subcover cardinalities `Dynamics.subcoverMincard`, cover diameters `Dynamics.coverDiam`,
  and Lebesgue-number cover lemmas.
- `PaperLib.Analysis.Subadditive.PositiveFekete`: Fekete's subadditive limit theorem on
  `ℝ`-valued sequences.

## Module & Source Correspondence

| Paper Section (`main.tex`) | Module | Key Results Formalized |
|:--- |:--- |:--- |
| §2 Preliminaries (Defs 2.1–2.2, Lemmas 2.3–2.4), §4 Factor maps (Prop 4.4, Lemma 4.5) | `PaperLib.Dynamics.DeaconuRenault.Basic` | `DeaconuRenaultMap`, `IsConjugacy`, `isConjugacy_tfae`, `IsConjugacy.image_iterDom`, `IsConjugacy.eqOn_iter`, `IsFactorMap`, `IsFactorMap.preimage_iterDom_eq`, `IsFactorMap.apply_iter` |
| §3 Metric entropy (Eq (1), Defs 3.6/3.9/3.14/3.20, Lems 3.5/3.7, Props 3.11–3.13/3.19/3.22, Hyp 3.17, Thm 3.24) | [`MetricEntropy.lean`](Papers/arxiv_2301_09238/MetricEntropy.lean) | `DR.orbitDomainIndices`, `DR.dynDist`, `DR.spanCard`, `DR.sepCard`, `DR.ssepCard`, `DR.sspanCard`, `DR.metricEntropy`, `DR.ssepCard_mono_succ`, `DR.metricEntropy_eq_of_metricsUniformlyEquiv`, `DR.metricEntropy_eq_of_uniformConjugacy` |
| §3 Exs 3.2/3.3/3.23, §4 Factor maps (Thm 4.6, Ex 4.7; Prop 4.4 & Lemma 4.5 in `PaperLib.Dynamics.DeaconuRenault.Basic`), §5 Invariant subsets (Prop 5.3) | [`FactorAndRestriction.lean`](Papers/arxiv_2301_09238/FactorAndRestriction.lean) | `halfDoublingMap_dynDist_three_not_triangle`, `cantorBlockShift_dynDist_two_not_triangle`, `DR.metricEntropy_le_of_uniformFactor`, `example_uniformContinuous_not_factor_entropy_increase`, `DR.metricEntropy_eq_iSup_restrict_of_isClosed`, `DR.metricEntropy_eq_iSup_restrict_of_pairwiseDisjoint` |
| §6 Open-cover entropy (Defs 6.1/6.3/6.8/6.14, Lems 6.5/6.6/6.11/6.15, Props 6.7/6.10/6.16, Cor 6.12) | [`CoverEntropy.lean`](Papers/arxiv_2301_09238/CoverEntropy.lean) | `DR.coverPreimage`, `DR.dynCover`, `DR.dynSubset`, `DR.subcoverMincard_dynCover_add_le`, `DR.topologicalEntropy`, `DR.topologicalEntropy_eq_iSup_subset_dom_of_isClosed_dom`, `DR.tendsto_coverEntropyRel_of_coverDiam_tendsto_zero` |
| §6 Lemma 6.17 & Thm 6.18, conjugacy invariance | [`EntropyComparison.lean`](Papers/arxiv_2301_09238/EntropyComparison.lean) | `DR.subcoverMincard_dynCover_le_sspanCard`, `DR.topologicalEntropy_le_metricEntropy`, `DR.topologicalEntropy_eq_of_isConjugacy`, `DR.topologicalEntropy_eq_metricEntropy_of_compactSpace` |
| §7.1–7.2 Ultragraph shift metrics (Props 7.7, 7.9, 7.12, Lemma 7.11, Cor 7.13, and explicit enumeration) | [`UltragraphMetrics.lean`](Papers/arxiv_2301_09238/UltragraphMetrics.lean) | `UltragraphShift.hasDenseNextDomain_shiftMap`, `UltragraphShift.rfum_decomp_unique`, `UltragraphShift.metricsUniformlyEquiv_ultragraphMetricSpace`, `UltragraphShift.metricsUniformlyEquiv_full_simple`, `UltragraphShift.metricEntropy_eq_metricEntropyWith`, `UltragraphShift.tabajaraEnum` |
| §7.3 Row-finite graphs (Prop 7.16, sharpness ladder, Props 7.18–7.19) | [`GraphMetricsEntropy.lean`](Papers/arxiv_2301_09238/GraphMetricsEntropy.lean) | `GraphShift.metricsUniformlyEquiv_ultragraph_stdEdge_of_isFinite`, `GraphShift.not_metricUniformlyContWrt_ladderGraph`, `GraphShift.topologicalEntropy_eq_pathLimit_of_isFinite`, `GraphShift.metricsUniformlyEquiv_ultragraph_gurevich_of_isLocallyFinite` |
| §7.3 Finite subgraph supremum (Thm 7.21) | [`GraphSubgraphEntropy.lean`](Papers/arxiv_2301_09238/GraphSubgraphEntropy.lean) | `GraphShift.Subgraph.core`, `GraphShift.topologicalEntropy_eq_limsup_finitePaths`, `GraphShift.topologicalEntropy_eq_iSup_subgraph`, `GraphShift.sinkSubgraph_counterexample` |
| §7.3 Gurevich transfer matrix word coding | [`GurevichTransferMatrix.lean`](Papers/arxiv_2301_09238/GurevichTransferMatrix.lean) | `GraphShift.wOfList`, `GraphShift.gurevich_ssepCard_le_wCard`, `GraphShift.QWords_trunc_lower`, `GraphShift.QWords_inf_upper` |
| §7.3 Bowen–Gurevich supremum & Corollaries (Cors 7.20, 7.22) | [`GurevichSubgraphEntropy.lean`](Papers/arxiv_2301_09238/GurevichSubgraphEntropy.lean) | `GraphShift.gurevichMetricEntropy_eq_iSup_subgraph`, `GraphShift.andorinha_topologicalEntropy_eq_metricEntropy_of_isLocallyFinite` |
| §7.3 Examples 7.23 & 7.24 (two-way ladder and disjoint union with 3-petal rose) | [`GraphExamplesEntropy.lean`](Papers/arxiv_2301_09238/GraphExamplesEntropy.lean) | `GraphShift.twoWayLadderSub_subgraphTopologicalEntropy`, `GraphShift.twoWayLadderGraph_entropy_eq_log_two`, `GraphShift.rose3Graph_entropy_eq_log_three`, `GraphShift.ladderDisjointRose_entropy_eq_log_three` |
| §7.4 Entropy of the Renewal shift | [`RenewalEntropy.lean`](Papers/arxiv_2301_09238/RenewalEntropy.lean) | `renewalUltragraph`, `renewalShiftMap`, `compactSpace_renewalShiftPoint`, `renewal_subcoverMincard_dynCover`, `renewal_tendsto_coverDiam`, `renewal_topologicalEntropy` |
| Source discrepancy witnesses | [`ErrataCounterexamples.lean`](Papers/arxiv_2301_09238/ErrataCounterexamples.lean) | Compiling counterexamples for the six compiled source discrepancies listed in `## Formalization Notes` |

## Verification

- Barrel entrypoint: [`Papers/arxiv_2301_09238/`](Papers/arxiv_2301_09238/) (target `Papers.arxiv_2301_09238`).
- Verified under standard Lean axioms with `lake build`,
  `lake exe runLinter --no-build`,
  `lake exe module-system Papers.arxiv_2301_09238`, and
  `lake exe axioms --module Papers.arxiv_2301_09238`.
