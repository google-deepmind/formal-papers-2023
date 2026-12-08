# On the *rna* Number of Powers of Cycles (`arXiv:2309.08514v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *"On the rna number of powers of cycles"* by Deepak Sehrawat, Anil Kumar,
and Sweta Ahlawat (`arXiv:2309.08514v1`).

## Source & Attribution

* **Title**: *On the rna number of powers of cycles*
* **Authors**: Deepak Sehrawat, Anil Kumar, and Sweta Ahlawat (Department of Mathematics, Pandit
  Neki Ram Sharma Government College Rohtak, Rohtak, India)
* **Copyright**: Copyright © 2023 Deepak Sehrawat, Anil Kumar, and Sweta Ahlawat (retained under
  the source license below)
* **Source**: https://arxiv.org/abs/2309.08514 — formalized from `arXiv:2309.08514v1` (submitted
  September 15, 2023; published in *Indian J. Discret. Math.*, Vol. 10, No. 2 (2024), pp. 93–103)
* **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
* **Disclaimer of Warranties**: The original paper is provided under `CC BY 4.0` without warranties
  or conditions of any kind (see Section 5, *Disclaimer of Warranties and Limitation of Liability*,
  of https://creativecommons.org/licenses/by/4.0/legalcode).
* **Modifications / Adaptation Notice**: `Papers/arxiv_2309_08514/`, the Lean 4 modules under
  `Papers/arxiv_2309_08514/`, and the companion files `README.md` constitute an
  AI-generated Lean 4 formalization adapted and translated from `arXiv:2309.08514v1`. No
  endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

* **Axiomatic foundation**: Every definition, proposition, lemma, numbered equation, and theorem in
  `arXiv:2309.08514v1`—together with the cited introductory baselines
  $\sigma^-(K_n) = \lfloor n / 2 \rfloor \lceil n / 2 \rceil$,
  $\sigma^-(C_n^d) = \lfloor n / 2 \rfloor \lceil n / 2 \rceil$ for $d \ge \lfloor n / 2 \rfloor$,
  and $\sigma^-(C_n) = 2$ for $n \ge 3$, as well as Mader's theorem on the edge-connectivity of
  connected vertex-transitive graphs—is formalized and proved in **standard Lean axioms**
  (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero `megatheorem` or
  custom axioms.
* **Open conjecture handling**: Conjecture 1 ($\sigma^-(C_n^d) = d(d + 1)$ for all
  $4 \le d < \lfloor n / 2 \rfloor$), posed as an open problem at the end of Section 3.2, is
  defined canonically as the `Prop` predicate `SimpleGraph.CyclePowerRnaConjecture` in
  `PaperLib.Combinatorics.SimpleGraph.CyclePower` and assumed only via an explicit hypothesis
  `(h : CyclePowerRnaConjecture)` in the conditional consequences
  `Papers.arxiv_2309_08514.CyclePowerRnaConjecture.rnaNumber_eq` and
  `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_eq_of_conjecture`.
* **Canonical mathematical carriers**: Underlying graphs are modeled on Mathlib's `SimpleGraph V`,
  with cycle powers `(cycleGraph n).graphPower d` on `Fin n`, 1-based parity labelings
  $f : V \simeq \mathrm{Finset.Icc}\,1\,|V|$ (`Papers.arxiv_2309_08514.iccParitySignature`), Harary
  partitions (`SimpleGraph.IsHararySet`) and edge cuts (`SimpleGraph.edgeBoundaryFinset`),
  edge-connectivity (`SimpleGraph.edgeConnectivity`), and circulant realizations
  (`SimpleGraph.circulantGraph`).
* **Formalization notes**: None (`## Formalization Notes`).

## Section-to-Module Mapping

| Source Section & Item (`arXiv:2309.08514v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| **Section 1** — Cycle-power collapse $C_n^d = K_n$ ($d \ge \lfloor n/2 \rfloor$), $\sigma^-(K_n) = \lfloor n/2 \rfloor \lceil n/2 \rceil$, $\sigma^-(C_n) = 2$ ($n \ge 3$) | `PaperLib.Combinatorics.SimpleGraph.ParitySigned`, `PaperLib.Combinatorics.SimpleGraph.CyclePower` | `SimpleGraph.cycleGraph_graphPower_eq_top_of_half_le`, `SimpleGraph.rnaNumber_top`, `SimpleGraph.rnaNumber_cycleGraph_graphPower_of_half_le`, `SimpleGraph.rnaNumber_cycleGraph` |
| **Section 2, Definition 1** — 1-based parity labelings $f : V(G) \to \{1, \dots, n\}$, parity signed graphs $(G, \sigma_f)$, and cycle balance | `PaperLib.Combinatorics.SimpleGraph.ParitySigned`, `Papers.arxiv_2309_08514.Preliminaries` | `Papers.arxiv_2309_08514.finEquivIccOne`, `Papers.arxiv_2309_08514.iccParitySignature`, `Papers.arxiv_2309_08514.isParitySignature_iff_exists_iccParitySignature`, `Papers.arxiv_2309_08514.isBalanced_iff_forall_isCycle_even_countP_neg`, `Papers.arxiv_2309_08514.iccParitySignature_isBalanced`, `SimpleGraph.IsParitySignature.isBalanced` |
| **Section 2, Definition 2** — *rna* number $\sigma^-(G)$, parity sets $V_1, V_2$, and minimum equicut characterization | `PaperLib.Combinatorics.SimpleGraph.ParitySigned`, `Papers.arxiv_2309_08514.Preliminaries` | `SimpleGraph.rnaNumber`, `Papers.arxiv_2309_08514.rnaNumber_eq_sInf_iccParitySignature`, `Papers.arxiv_2309_08514.iccOddParitySet`, `Papers.arxiv_2309_08514.iccEvenParitySet`, `SimpleGraph.rnaNumber_eq_sInf_edgeBoundaryFinset`, `SimpleGraph.rnaNumber_eq_sInf_harary` |
| **Section 2, Proposition 1** — Parity signed graphs via switching $(G, +)$ at a set of cardinality $\lfloor n / 2 \rfloor$ | `PaperLib.Combinatorics.SimpleGraph.ParitySigned`, `Papers.arxiv_2309_08514.Preliminaries` | `SimpleGraph.isParitySignature_iff_exists_switchSet`, `Papers.arxiv_2309_08514.exists_iccParitySignature_iff_exists_switchSet` |
| **Section 2, Proposition 2** — Transformation between parity signed graphs via sequences of two-vertex parity switchings | `PaperLib.Combinatorics.SimpleGraph.ParitySigned`, `Papers.arxiv_2309_08514.Preliminaries` | `SimpleGraph.IsParitySwitchStep`, `SimpleGraph.isParitySignature_iff_reflTransGen_isParitySwitchStep`, `Papers.arxiv_2309_08514.IsIccParitySwitchStep`, `Papers.arxiv_2309_08514.isParitySignature_iff_reflTransGen_isIccParitySwitchStep` |
| **Section 2, Proposition 3** — Edge-connectivity lower bound $\sigma^-(G) \ge \lambda(G)$ | `PaperLib.Combinatorics.SimpleGraph.ParitySigned`, `Papers.arxiv_2309_08514.Preliminaries` | `SimpleGraph.edgeConnectivity_le_rnaNumber`, `SimpleGraph.le_rnaNumber_of_edgeConnectivity_eq_nat` |
| **Section 3, Lemma 1** — Spanning-subgraph monotonicity ($H \le G$ and $\sigma^-(H) = r \implies \sigma^-(G) \ge r$) | `Papers.arxiv_2309_08514.Preliminaries` | `Papers.arxiv_2309_08514.rnaNumber_ge_of_spanning_subgraph` |
| **Section 3** — Circulant realization $C(n, \{1, \dots, d\})$, degree formulas ($2k$ vs $2k - 1$), vertex-transitivity, and Mader's theorem $\lambda(C_n^d) = 2d$ | `PaperLib.Combinatorics.SimpleGraph.ParitySigned`, `PaperLib.Combinatorics.SimpleGraph.CyclePower`, `Papers.arxiv_2309_08514.GeneralBounds` | `SimpleGraph.IsVertexTransitive.edgeConnectivity_eq_degree`, `SimpleGraph.cycleGraph_graphPower_eq_circulantGraph`, `SimpleGraph.degree_circulantGraph_fin`, `SimpleGraph.degree_cycleGraph_graphPower`, `Papers.arxiv_2309_08514.edgeConnectivity_cycleGraph_graphPower_eq` |
| **Section 3, Equations (1)–(5) & Theorem 2** — Half-cycle arc $X$, midpoint-reflection and vertex-cut formulas, and $2d \le \sigma^-(C_n^d) \le d(d + 1)$ for $2 \le d < \lfloor n / 2 \rfloor$ | `Papers.arxiv_2309_08514.GeneralBounds` | `Papers.arxiv_2309_08514.canonicalHalfArc`, `Papers.arxiv_2309_08514.vertexCutCard`, `Papers.arxiv_2309_08514.card_edgeBoundaryFinset_canonicalHalfArc_odd_half`, `Papers.arxiv_2309_08514.vertexCutCard_canonicalHalfArc_compl_mid_odd_half`, `Papers.arxiv_2309_08514.vertexCutCard_canonicalHalfArc_compl_lt_odd_half`, `Papers.arxiv_2309_08514.card_edgeBoundaryFinset_canonicalHalfArc_even_half`, `Papers.arxiv_2309_08514.vertexCutCard_canonicalHalfArc_compl_lt_even_half`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_bounds` |
| **Section 3.1, Theorem 3** — Exact *rna* number $\sigma^-(C_n^2) = 6$ for $n \ge 6$ | `Papers.arxiv_2309_08514.GeneralBounds` | `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_two`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_six_two`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_seven_two` |
| **Section 3.2, Theorem 4** — Exact *rna* number $\sigma^-(C_n^3) = 12$ for $n \ge 8$ (plus concrete evaluations on $C_8^3, C_9^3, C_{10}^3, C_{11}^3, C_{12}^3$) | `Papers.arxiv_2309_08514.CubePower` | `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_three`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_eight_three`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_nine_three`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_ten_three`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_eleven_three`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_twelve_three` |
| **Section 3.2, Conjecture 1** — Open conjecture $\sigma^-(C_n^d) = d(d + 1)$ for $4 \le d < \lfloor n / 2 \rfloor$ and conditional unification across $1 \le d < \lfloor n / 2 \rfloor$ | `PaperLib.Combinatorics.SimpleGraph.CyclePower`, `Papers.arxiv_2309_08514.CubePower` | `SimpleGraph.CyclePowerRnaConjecture`, `Papers.arxiv_2309_08514.CyclePowerRnaConjecture.rnaNumber_eq`, `Papers.arxiv_2309_08514.rnaNumber_cycleGraph_graphPower_eq_of_conjecture` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2309_08514
```
