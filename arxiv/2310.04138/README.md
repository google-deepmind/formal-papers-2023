# Universality for Transversal Hamilton Cycles (`arXiv:2310.04138v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Candida Bowtell, Patrick Morris, Yanitsa Pehova, and Katherine Staden, *Universality for
transversal Hamilton cycles*, `arXiv:2310.04138v2` (submitted 2023-10-06, updated 2025-01-10;
*Bulletin of the London Mathematical Society*, 57 (3), 711–729, 2025, DOI:
https://doi.org/10.1112/blms.13223).

Three auxiliary statements in the paper omit standard upper bounds on real parameters
($\varepsilon \le 3/2$ in the Chernoff bound and $\beta \le 1$ in two reservoir-size results), and
Proposition 5.2 contains a minor endpoint typo in its statement ($b_1$ in place of $b_0$, while the
paper's own proof uses $b_0$). None of these affects the main results (Theorem 1.2 and Theorem 1.3),
where the relevant parameters are always chosen in the small asymptotic regime
$0 < 1/n \ll \gamma \ll \beta \ll \alpha \le 1$. Below we record each statement discrepancy
together with its formal counterexample (where applicable) and repaired Lean theorem.

---

### 1. Lemma 2.1 (Chernoff bounds)

- **Source statement**: For every $\varepsilon > 0$ and every binomially or hypergeometrically
  distributed random variable $X$ with mean $\mu$,
  $$\mathbb{P}(|X - \mu| \ge \varepsilon \mu) \le 2 e^{-\varepsilon^2 \mu / 3}.$$
- **Note**: Frieze and Karoński (*Introduction to Random Graphs*, Corollary 21.7) state this
  two-sided bound under $0 < \varepsilon \le 3/2$ (typically $0 < \varepsilon \le 1$). Without an
  upper bound on $\varepsilon$, the right-hand side decays as $e^{-\Omega(\varepsilon^2)}$ while
  $\mathbb{P}(X = n)$ remains positive and independent of $\varepsilon$ once
  $(1 + \varepsilon)\mu \le n$.
  - For $X \sim \mathrm{Bin}(2, 1/10)$ ($\mu = 1/5$) and $\varepsilon = 9$,
    $\mathbb{P}(|X - \mu| \ge 9\mu) \ge \mathbb{P}(X = 2) = 1/100 > 2 e^{-27/5}$.
  - For $X \sim \mathrm{Hypergeom}(100, 2, 2)$ ($\mu = 1/25$) and $\varepsilon = 49$,
    $\mathbb{P}(|X - \mu| \ge 49\mu) \ge \mathbb{P}(X = 2) = 1/4950 > 2 e^{-4802/150}$.
- **Formal counterexamples and repair** (`Papers/arxiv_2310_04138/ChernoffHall.lean`):
  - Counterexamples: `Papers.arxiv_2310_04138.binomial_chernoff_unbounded_eps_counterexample` and
    `Papers.arxiv_2310_04138.hypergeometric_chernoff_unbounded_eps_counterexample`.
  - Amended bounds for $0 \le \varepsilon \le 3/2$:
    `Papers.arxiv_2310_04138.measureReal_abs_sub_ge_mul_le_exp_of_hasLaw_binomial`,
    `Papers.arxiv_2310_04138.binomial_real_abs_sub_ge_mul_le_exp`,
    `Papers.arxiv_2310_04138.hypergeometricMeasure_real_abs_sub_ge_mul_le_exp`, and
    `Papers.arxiv_2310_04138.measureReal_abs_sub_ge_mul_le_exp_of_hasLaw_hypergeometric`.

---

### 2. Proposition 2.3 (Degree-balanced subset)

- **Source statement**: Given $\alpha, \beta > 0$, for every sufficiently large $n$ and every
  graph collection $\mathbf{G} = (G_1, \dots, G_n)$ on $V = [n]$ with
  $\delta(\mathbf{G}) \ge (1/2 + \alpha)n$, there exists $Z \subseteq V$ of size $\beta n$
  preserving relative degrees at least $(1/2 + \alpha/2)|Z|$ into $Z$ and
  $(1/2 + \alpha/2)|V \setminus Z|$ into $V \setminus Z$.
- **Note**: The hypothesis $\beta > 0$ omits $\beta \le 1$. Whenever $\beta > 1$ (for
  instance $\alpha = 1/4$ and $\beta = 2$ on the complete graph collection on $V = [n]$ for
  $n \ge 4$), $\lfloor \beta n \rfloor > n = |V|$, so no subset $Z \subseteq V$ of cardinality
  $\lfloor \beta n \rfloor$ can exist.
- **Formal counterexample and repair** (`Papers/arxiv_2310_04138/DegreePartition.lean`):
  - Counterexample: `Papers.arxiv_2310_04138.not_exists_degree_balanced_subset_of_one_lt`.
  - Amended statements for $0 < \beta \le 1$:
    `Papers.arxiv_2310_04138.exists_degree_balanced_subset`,
    `Papers.arxiv_2310_04138.exists_degree_balanced_subset_fin`, and
    `Papers.arxiv_2310_04138.exists_degree_balanced_subset_of_card_bounds`.

---

### 3. Lemma 5.1 (Robustly matchable bipartite graph)

- **Source statement**: For every $\beta > 0$ and $m$ sufficiently large, there exists a
  bipartite graph $B$ with vertex classes $X$ and $Y \cup Z$ such that $|X| = 3m$, $|Y| = 2m$,
  $|Z| = m + \beta m$, $2 \le \delta(B) \le \Delta(B) \le 40$, and for every $Z' \subseteq Z$ with
  $|Z'| = \beta m$, $B[X, Y \cup (Z \setminus Z')]$ has a perfect matching.
- **Note**: Double-counting the edges of $B$ between $X$ and $Y \cup Z$ yields
  $$2(3m + \lfloor \beta m \rfloor) = 2(|Y| + |Z|) \le \sum_{v \in Y \cup Z} d_B(v)
    = \sum_{x \in X} d_B(x) \le 40 \cdot 3m = 120m,$$
  which forces $\lfloor \beta m \rfloor \le 57m$. Thus no such bipartite graph exists for
  $\beta > 57$ (for example $\beta = 58$) once $m \ge 1$. Moreover, Nenadov and Pehova
  (*SIAM J. Discrete Math.* **34**(2), 2020, Lemma 2.3) construct such templates in the regime
  $0 < \beta \le 1$, which covers all uses in Subsection 5.2 (where $\gamma \ll \beta$ gives
  $r = |Z| - m \le m$).
- **Formal counterexample and repair** (`Papers/arxiv_2310_04138/AbsorbingPath.lean` and
  `PaperLib/Combinatorics/ExtremalGraphTheory/`):
  - Counterexamples: `Papers.arxiv_2310_04138.not_exists_robustlyMatchable_bipartite_fiftyEight`
    (along with `SimpleGraph.not_exists_robustlyMatchableBipartite_of_gt_57` and
    `SimpleGraph.not_exists_robustlyMatchableBipartite_real_of_gt_57`).
  - Repaired existence theorem for $0 < \beta \le 1$:
    `Papers.arxiv_2310_04138.exists_robustlyMatchable_bipartite_template` (wrapping
    `SimpleGraph.exists_robustlyMatchableBipartite`).

---

### 4. Proposition 5.2 (Absorbing gadget endpoints)

- **Source statement**: Any copy of $F_\ell$ in $\mathbf{G}$ with vertex set $A \cup B \cup C$ is
  an $A$-absorbing gadget with endpoints $b_1, b_{3\ell+1} \in B$.
- **Note**: The statement lists the first endpoint as $b_1$ instead of $b_0$, whereas the proof
  immediately following Proposition 5.2 constructs a $b_0, b_{3\ell+1}$-path $P_{a_i}$ for every
  $a_i \in A$ (and for $\ell \ge 1$, when $a_1$ is not absorbed, $b_0$ has degree $1$ in
  $F_\ell \setminus \{a_1\}$ and must be an endpoint).
- **Formalization** (`Papers/arxiv_2310_04138/GadgetGraph.lean`):
  - `Papers.arxiv_2310_04138.isAbsorbingGadget_of_isPatternEmbedding` formalizes Proposition 5.2
    with the mathematically intended endpoints $b_0$ and $b_{3\ell+1}$ matching the proof.

## Source & Attribution

- **Title**: *Universality for transversal Hamilton cycles*
- **Author(s)**: Candida Bowtell, Patrick Morris, Yanitsa Pehova, Katherine Staden
- **Copyright**: Copyright © 2025 Candida Bowtell, Patrick Morris, Yanitsa Pehova, Katherine Staden (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.04138v2 (`arXiv:2310.04138v2`, submitted 2023-10-06, updated 2025-01-10); DOI: https://doi.org/10.1112/blms.13223; *Bulletin of the London Mathematical Society*, 57 (3), 711–729, 2025
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Mathematical Scope

This directory formalizes the mathematical definitions, constructions, algorithms, propositions,
lemmas, tightness counterexample, and main theorems of Bowtell, Morris, Pehova, and Staden
(`arXiv:2310.04138v2`)
**under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero external
megatheorems and zero unproved conjecture hypotheses.

Given any $\alpha > 0$, for every sufficiently large $n$, every $m$-graph collection
$\mathbf{G} = \{G_1, \dots, G_m\}$ on an $n$-vertex set $V$ with minimum degree
$\delta(\mathbf{G}) \ge (1/2 + \alpha)n$, and every edge-color pattern $\chi : [n] \to [m]$,
$\mathbf{G}$ contains a Hamilton cycle whose $i$-th edge belongs to $G_{\chi(i)}$
(`Papers.arxiv_2310_04138.exists_patternHamiltonCycle`,
`Papers.arxiv_2310_04138.exists_patternHamiltonCycle_fin`, and
`Papers.arxiv_2310_04138.isPatternUniversal_cycleGraph_of_collectionMinDegree`). In contrast,
the Gupta–Hamann–Parczyk–Sgueglia construction on $n = 2k \ge 4$ vertices shows that the exact
Dirac bound $\delta(\mathbf{G}) \ge n/2$ does not suffice to guarantee all Hamilton cycle color
patterns (`Papers.arxiv_2310_04138.tightness_counterexample_fin_even`).

Three auxiliary statements in the paper (Lemma 2.1, Proposition 2.3, and Lemma 5.1) omit upper
bounds on $\varepsilon$ or $\beta$, and Proposition 5.2 has a minor endpoint typo ($b_1$ for $b_0$)
in its statement; see `## Formalization Notes` for the statement discrepancies, genuine-carrier
counterexamples, and amended theorems.

---

## Module Map

### Shared Prerequisite Modules (`PaperLib/`)

- `PaperLib.Combinatorics.SimpleGraph.PatternCollection`: `SimpleGraph.collectionMinDegree`,
  `SimpleGraph.IsPatternEmbedding`, and `SimpleGraph.IsPatternPath` (with reversal, concatenation,
  cherry builders, and `SimpleGraph.Walk` bridges).
- `PaperLib.Combinatorics.SimpleGraph.PatternHamiltonian`: `SimpleGraph.IsPatternHamiltonCycle`,
  equivalence with `SimpleGraph.Walk.IsHamiltonianCycle` in `⨆ j, G j` for `3 ≤ Fintype.card V`,
  and two-path cycle gluing (`SimpleGraph.IsPatternHamiltonCycle.of_two_paths`).
- `PaperLib.Combinatorics.ExtremalGraphTheory.RobustBipartiteTemplate`: Montgomery /
  Nenadov–Pehova robustly matchable bipartite template predicate
  `SimpleGraph.IsRobustlyMatchableBipartite`, isomorphism transport, and edge double-counting
  impossibility for $r > 57m$ ($\beta > 57$).
- `PaperLib.Combinatorics.ExtremalGraphTheory.RobustBipartiteMatching`: probabilistic
  permutation-model construction and Hall marriage verification establishing
  `SimpleGraph.exists_robustlyMatchableBipartite` for all $0 < \beta \le 1$.

### Paper Modules (`Papers/arxiv_2310_04138/`)

| Module | Paper correspondence | Key declarations |
|:--- |:--- |:--- |
| `ChernoffHall.lean` | Section 2: Lemma 2.1 (Chernoff bounds), Lemma 2.2 (Dirac's theorem for bipartite graphs) | `measureReal_abs_sub_ge_mul_le_exp_of_hasLaw_binomial`, `measureReal_abs_sub_ge_mul_le_exp_of_hasLaw_hypergeometric`, `binomial_chernoff_unbounded_eps_counterexample`, `hypergeometric_chernoff_unbounded_eps_counterexample`, `exists_isPerfectMatching_of_isBipartiteWith_minDegree` |
| `DegreePartition.lean` | Section 2 & Section 4: Proposition 2.3, Proposition 2.4, random $K$-partitions | `IsBalancedPartition`, `isBalancedPartition_iff_equitableOn`, `exists_degree_balanced_subset`, `exists_degree_balanced_subset_of_card_bounds`, `not_exists_degree_balanced_subset_of_one_lt`, `exists_balanced_partition_crossDegree_ge`, `exists_cherry_connector`, `exists_cherry_patternPath` |
| `DegenerateEmbed.lean` | Section 5.1: Lemma 5.4 | `card_commonCrossNeighbors_ge`, `exists_isPatternEmbedding_of_isDegeneracyOrdering`, `exists_isPatternEmbedding_of_collectionMinDegree` |
| `GadgetGraph.lean` | Section 5.1: $L$-absorbing gadget definition, $F_\ell$ construction, Proposition 5.2 | `IsAbsorbingGadget`, `absorbingGadgetGraph`, `absorbingGadgetColor`, `isAbsorbingGadget_of_isPatternEmbedding` |
| `AbsorbingGadget.lean` | Section 5.1: $2$-degeneracy ordering of $F_\ell$, Lemma 5.3 | `absorbingGadgetOrdering`, `isDegeneracyOrdering_absorbingGadgetOrdering`, `exists_absorbingGadget_avoiding`, `exists_absorbingGadget_avoiding_le_forty` |
| `AbsorbingPath.lean` | Section 3 & Section 5: Lemma 5.1, Lemma 3.1 | `not_exists_robustlyMatchable_bipartite_fiftyEight`, `exists_robustlyMatchable_bipartite_template`, `exists_absorbingPath`, `exists_absorbingPath_two_floors` |
| `PathBite.lean` | Section 6: Algorithm `Path builder` | `HasBiteDeg`, `BiteChoices`, `bitePaths`, `biteRem`, `hasLaw_biteRem_uniformOn`, `hasLaw_crossDegree_biteRem_hypergeometric` |
| `PathCollection.lean` | Section 3 & Section 6: Lemma 3.2 | `exists_pathCollection_of_balancedPartition`, `exists_pathCollection_of_kPartite`, `exists_pathCollection_fin` |
| `LongPath.lean` | Section 4: complementary $z_2, z_1$-path $P_L$ | `exists_complement_patternPath` |
| `MainTheorem.lean` | Sections 1.2, 1.3 & 4: Problem 1.1 (pattern embedding / `IsPatternUniversal`), Theorem 1.2 (arbitrary-pattern Hamiltonicity), Theorem 1.3 (canonical-pattern Hamiltonicity) | `IsPatternUniversal`, `isPatternUniversal_const_iff`, `isPatternUniversal_cycleGraph_iff`, `exists_canonical_patternHamiltonCycle`, `exists_canonical_patternHamiltonCycle_fin`, `exists_patternHamiltonCycle`, `exists_patternHamiltonCycle_fin`, `isPatternUniversal_cycleGraph_of_collectionMinDegree`, `exists_main_theorem_nonvacuous` |
| `Tightness.lean` | Section 1.4: Tightness construction | `tightnessCollection`, `tightnessPattern`, `not_exists_isPatternHamiltonCycle_tightnessCollection`, `tightness_counterexample_fin_even`, `tightness_ordered_counterexample_fin_even` |
