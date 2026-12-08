# Generalized Pell Graphs (`arXiv:2307.13317v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Generalized Pell graphs* by Vesna Iršič, Sandi Klavžar, and Elif Tan (`arXiv:2307.13317v2`).

## Source & Attribution

- **Title**: *Generalized Pell graphs*
- **Author(s)**: Vesna Iršič, Sandi Klavžar, Elif Tan
- **Copyright**: Copyright © 2023 Vesna Iršič, Sandi Klavžar, Elif Tan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.13317 (`arXiv:2307.13317v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every numbered proposition, theorem, and corollary in `main.tex` (`arXiv:2307.13317v2`) is formalized inside `namespace Papers.arxiv_2307_13317` on canonical `Mathlib` and `PaperLib` carriers (`LinearRecurrence.kFib`, `SimpleGraph.fibonacciCube`, `SimpleGraph.hypercubeGraph`, `SimpleGraph.HasHamiltonianPath`, `SimpleGraph.inducedCubeCount`, `SimpleGraph.cubePolynomial`) together with `IsMedianGraph` in `Median.lean`, and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

- **Source discrepancy repaired**: In Corollary 5.6 (`cor:Delta-1`, `main.tex:983-986`), the literal formula in `arXiv:2307.13317v2` swaps base and exponent in both terms. Both a concrete counterexample at $(n, k) = (2, 3)$ and the sharp repaired formula are formalized in [`Degrees.lean`](Papers/arxiv_2307_13317/Degrees.lean); see [Formalization Notes](#formalization-notes).
- **Open problems**: The three open problems stated in the Concluding remarks (`main.tex:1048-1063`) and the informal comparison remarks regarding Došlić–Podrug's $\Pi_n^k$ (`arXiv:2307.14054`) are not theorem claims and are left unproved as in the source paper.

## Module Map

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2307_13317/`](Papers/arxiv_2307_13317/) | Umbrella module re-exporting all submodules |
| [`GraphDefs.lean`](Papers/arxiv_2307_13317/GraphDefs.lean) | Generalized Pell strings `KPellString`, generalized Pell graphs `kPellGraph`, fundamental decomposition (`kPellStringDecompEquiv`, `kPellGraphZeroIsoBot`, `kPellGraphOneIsoPathGraph`, `kPellGraphNonKKIsoBoxProd`, `kPellGraphHeadLetterIso`, `kPellGraphHeadKKIso`, `existsUnique_neighbor_consKK`), and letter/run counts (`countLetter`, `countRuns`) |
| [`Defs.lean`](Papers/arxiv_2307_13317/Defs.lean) | Specialization of `LinearRecurrence.kFib` (`kFib_two_eq_pell_int`, `kFib_two_eq_pell`), generating function (`kFibGF`, `kFibGF_mul_denom`, `kFibGF_eq`), and order $|V(\Pi_{n,k})| = F_{n+1,k}$ (`card_kPellString_int`, `card_kPellString`) |
| [`Embedding.lean`](Papers/arxiv_2307_13317/Embedding.lean) | Hypercube embedding `phiPrime`, `kPellGraphEmbeddingHypercube`, constructive geodesics, and exact Hamming isometry (`dist_kPellGraph_eq_hammingDist_phiPrime`) |
| [`FibonacciEmbedding.lean`](Papers/arxiv_2307_13317/FibonacciEmbedding.lean) | Trailing-zero-deleted map `phi` and Proposition 5.8 (`kPellGraphEmbeddingFibonacciCube`) into `SimpleGraph.fibonacciCube` |
| [`Distance.lean`](Papers/arxiv_2307_13317/Distance.lean) | List-level distance `kPellListDist`, block decomposition `blockOf`, `maxDisjoint`, and general odd/even distance upper bounds |
| [`MajorityHelpers.lean`](Papers/arxiv_2307_13317/MajorityHelpers.lean) | Coordinatewise Boolean majority `boolMaj`, `listMaj`, `natMed3`, and recursive majority step lemmas |
| [`Majority.lean`](Papers/arxiv_2307_13317/Majority.lean) | Coordinatewise majority closure of $\varphi'(\Pi_{n,k})$ (`exists_phiPrimeList_eq_listMaj`, `exists_phiPrime_eq_maj`) |
| [`Median.lean`](Papers/arxiv_2307_13317/Median.lean) | Proposition 5.7 (`IsMedian`, `IsMedianGraph`, `isMedianGraph_kPellGraph`) |
| [`BasicProperties.lean`](Papers/arxiv_2307_13317/BasicProperties.lean) | Edge-count recurrence (`card_edgeFinset_kPellGraph_add_two`, `card_edgeFinset_kPellGraph_add_two_sub`), Proposition 3.1 (`kPellEdgeGF_mul_denom_sq`, `kPellEdgeGF_eq`), Proposition 3.2 (`card_edgeFinset_kPellGraph_eq_sum_int`, `card_edgeFinset_kPellGraph_eq_sum`), and Proposition 3.3 (`hasHamiltonianPath_kPellGraph`) |
| [`RadiusDiameter.lean`](Papers/arxiv_2307_13317/RadiusDiameter.lean) | Antipodal lower-bound witnesses, Proposition 4.1 (`radius_kPellGraph`), and Proposition 4.3 (`ediam_kPellGraph`, `diam_kPellGraph`) |
| [`Center.lean`](Papers/arxiv_2307_13317/Center.lean) | Center word families `thetaSet`, `phiSet`, `psiSet`, center membership criterion, and even-$k$ center set (`center_kPellGraph_even`) |
| [`CenterEvenIso.lean`](Papers/arxiv_2307_13317/CenterEvenIso.lean) | Even-$k$ induced Fibonacci-cube isomorphism (`center_kPellGraph_even_iso_fibonacciCube`) and cardinality (`ncard_center_kPellGraph_even`) of Theorem 4.2 |
| [`CenterOddPair.lean`](Papers/arxiv_2307_13317/CenterOddPair.lean) | Pair-partition witness `pairWitness`, `PairNormal`, and lower bound `kPellListDist_pairWitness` |
| [`CenterOddTools.lean`](Papers/arxiv_2307_13317/CenterOddTools.lean) | Shared odd-$k$ center exclusion tools (`not_mem_center_of_mem_k_odd`, `not_mem_center_odd_of_bad_letter`) |
| [`CenterOdd.lean`](Papers/arxiv_2307_13317/CenterOdd.lean) | Odd-$k$, odd-$n$ cases of Theorem 4.2 (`center_kPellGraph_odd_odd`, `ncard_center_kPellGraph_odd_odd`) |
| [`CenterOddEven.lean`](Papers/arxiv_2307_13317/CenterOddEven.lean) | Odd-$k$, even-$n$ cases of Theorem 4.2 (`center_kPellGraph_odd_even`, `ncard_center_kPellGraph_odd_even_nat`, `ncard_center_kPellGraph_odd_even`, `ncard_center_kPellGraph_odd_even_rat`) |
| [`CubePoly.lean`](Papers/arxiv_2307_13317/CubePoly.lean) | Proposition 5.1 (`cubePolynomial_kPellGraph_zero`, `cubePolynomial_kPellGraph_one`, `cubePolynomial_kPellGraph_add_two`), Proposition 5.2 (`cubePolyGF_mul_denom`, `cubePolyGF_eq_inverse`), and Proposition 5.3 (`cubePolynomial_kPellGraph_eq_sum`, `natDegree_cubePolynomial_kPellGraph`, `degree_cubePolynomial_kPellGraph`) on `SimpleGraph.cubePolynomial` |
| [`Degrees.lean`](Papers/arxiv_2307_13317/Degrees.lean) | Proposition 5.4 (`degree_kPellGraph_add_runs`, `degree_kPellGraph_eq`), Corollary 5.5 (`maxDegree_kPellGraph`, `minDegree_kPellGraph`), and Corollary 5.6 counterexample and repaired count (`cor_Delta_sub_one_counterexample`, `card_degree_eq_maxDegree_sub_one_two_three`, `not_cor_Delta_sub_one_literal`, `card_degree_eq_maxDegree_sub_one`) |

## Main Results Index

| Source Result (`main.tex`) | Lean Declaration(s) |
| :--- | :--- |
| Eq. (1)–(2): $k$-Fibonacci numbers & GF (`L95-103`) | `LinearRecurrence.kFib`, `LinearRecurrence.kFib_one_eq_fib`, `kFib_two_eq_pell_int`, `kFib_two_eq_pell`, `kFibGF_mul_denom`, `kFibGF_eq` |
| Section 3: Order & decomposition (`L234-369`) | `card_kPellString`, `kPellStringDecompEquiv`, `kPellGraphZeroIsoBot`, `kPellGraphOneIsoPathGraph`, `kPellGraphNonKKIsoBoxProd`, `kPellGraphHeadLetterIso`, `kPellGraphHeadKKIso`, `existsUnique_neighbor_consKK` |
| Eq. (4): Edge recurrence (`L436-445`) | `card_edgeFinset_kPellGraph_zero`, `card_edgeFinset_kPellGraph_one`, `card_edgeFinset_kPellGraph_add_two`, `card_edgeFinset_kPellGraph_add_two_sub` |
| Proposition 3.1 (`prop:gf-edges`, `L447-454`) | `kPellEdgeGF_mul_denom_sq`, `kPellEdgeGF_eq` |
| Proposition 3.2 (`L475-480`) | `card_edgeFinset_kPellGraph_eq_sum_int`, `card_edgeFinset_kPellGraph_eq_sum` |
| Proposition 3.3 (`prop:hamiltonian-path`, `L510-513`) | `hasHamiltonianPath_kPellGraph` |
| Proposition 4.1 (`prop:radius`, `L524-527`) | `radius_kPellGraph` |
| Theorem 4.2 (`thm:center`, `L588-603`) | `center_kPellGraph_even`, `center_kPellGraph_even_iso_fibonacciCube`, `ncard_center_kPellGraph_even`, `center_kPellGraph_odd_even`, `ncard_center_kPellGraph_odd_even_nat`, `ncard_center_kPellGraph_odd_even`, `ncard_center_kPellGraph_odd_even_rat`, `center_kPellGraph_odd_odd`, `ncard_center_kPellGraph_odd_odd` |
| Proposition 4.3 (`prop:diameter`, `L859-862`) | `ediam_kPellGraph`, `diam_kPellGraph` |
| Proposition 5.1 (`L901-910`) | `cubePolynomial_kPellGraph_zero`, `cubePolynomial_kPellGraph_one`, `cubePolynomial_kPellGraph_add_two` |
| Proposition 5.2 (`L914-921`) | `cubePolyGF_mul_denom`, `cubePolyGF_eq_inverse` |
| Proposition 5.3 (`L946-953`) | `cubePolynomial_kPellGraph_eq_sum`, `natDegree_cubePolynomial_kPellGraph`, `degree_cubePolynomial_kPellGraph` |
| Proposition 5.4 (`prop:degrees`, `L961-964`) | `degree_kPellGraph_add_runs`, `degree_kPellGraph_eq` |
| Corollary 5.5 (`cor:deltas`, `L973-976`) | `maxDegree_kPellGraph`, `minDegree_kPellGraph` |
| Corollary 5.6 (`cor:Delta-1`, `L983-986`) | `card_degree_eq_maxDegree_sub_one` (repaired), `cor_Delta_sub_one_counterexample`, `card_degree_eq_maxDegree_sub_one_two_three`, `not_cor_Delta_sub_one_literal` (see [Formalization Notes](#formalization-notes)) |
| Proposition 5.7 (`prp:median`, `L998-1001`) | `isMedianGraph_kPellGraph` |
| Proposition 5.8 (`prop:subgraph-fib`, `L1014-1017`) | `kPellGraphEmbeddingFibonacciCube` |

## Formalization Notes

This note documents a formula discrepancy present in Vesna Iršič, Sandi Klavžar, and Elif Tan, *Generalized Pell graphs* (`arXiv:2307.13317v2`).

### 1. Corollary 5.6 (`cor:Delta-1`, `main.tex:983-986`)

- **Compiled statement in `arXiv:2307.13317v2`**: Under the standing assumptions of Subsection 5.2 ($n \ge 1$ and $k \ge 3$), Corollary 5.6 states that the number of vertices of $\Pi_{n,k}$ of degree $\Delta(\Pi_{n,k}) - 1 = 2n - 1$ is
  $$n (n - 1)^{k - 2} + \sum_{\ell = 1}^{n} (n - \ell + 1) (n - \ell)^{k - 2}.$$
- **Discrepancy**: The base and exponent are transposed in both exponential factors. By the proof of Corollary 5.6 (`main.tex:988-990`), a vertex $t \in V(\Pi_{n,k})$ has degree $2n - 1$ iff either:
  1. $|t|_0 = 1$ and $|t|_{k-1} = |t|_k = 0$: there are $n$ choices for the position of $0$, and each of the remaining $n - 1$ positions takes a value in $\{1, \dots, k - 2\}$ ($k - 2$ choices), giving $n (k - 2)^{n - 1}$ vertices; or
  2. $|t|_0 = |t|_k = 0$, $|t|_{k-1} = \ell \in \{1, \dots, n\}$, and $t$ contains a single run of $k - 1$: there are $n - \ell + 1$ choices for the starting index of the run of length $\ell$, and each of the remaining $n - \ell$ positions takes a value in $\{1, \dots, k - 2\}$, giving $\sum_{\ell = 1}^{n} (n - \ell + 1) (k - 2)^{n - \ell}$ vertices.
- **Concrete counterexample**: For $n = 2$ and $k = 3$ (which satisfy the standing hypotheses $n \ge 1$ and $k \ge 3$ and avoid any $0^0$ convention ambiguity since $k - 2 = 1$), $\Delta(\Pi_{2,3}) = 4$ and there are $5$ vertices of degree $3$ in $\Pi_{2,3}$ (namely $01, 10, 12, 21, 22$), whereas the literal formula evaluates to $2 \cdot 1^1 + (2 \cdot 1^1 + 1 \cdot 0^1) = 4$.
- **Formalized disproof and repair** (proved under standard Lean axioms in [`Degrees.lean`](Papers/arxiv_2307_13317/Degrees.lean)):
  - Counterexample: `Papers.arxiv_2307_13317.cor_Delta_sub_one_counterexample` and `Papers.arxiv_2307_13317.card_degree_eq_maxDegree_sub_one_two_three`.
  - Negation of the literal universally quantified formula: `Papers.arxiv_2307_13317.not_cor_Delta_sub_one_literal`.
  - Repaired formula (for all $n \ge 1$ and $k \ge 3$): `Papers.arxiv_2307_13317.card_degree_eq_maxDegree_sub_one`, proving that the exact count is
    $$n (k - 2)^{n - 1} + \sum_{\ell = 1}^{n} (n - \ell + 1) (k - 2)^{n - \ell}.$$
