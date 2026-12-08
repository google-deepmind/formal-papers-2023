# Solving Combinatorial Optimization Problems on Fujitsu Digital Annealer (`arXiv:2311.05196`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical formulations, algebraic reductions, bounds, and optimization equivalences from Yu-Ting Kao, Jia-Le Liao, and Hsiu-Chuan Hsu, *Solving Combinatorial Optimization Problems on Fujitsu Digital Annealer* (`arXiv:2311.05196`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorems.

## Source & Attribution

- **Title**: *Solving Combinatorial Optimization Problems on Fujitsu Digital Annealer*
- **Author(s)**: Yu-Ting Kao, Jia-Le Liao, Hsiu-Chuan Hsu
- **Copyright**: Copyright © 2023 Yu-Ting Kao, Jia-Le Liao, Hsiu-Chuan Hsu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.05196 (`arXiv:2311.05196v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers 100% of the mathematical definitions, QUBO/Ising reductions, constraints, and structural properties in Section II (`paper.md:36-99`) together with the mathematical facts supporting the discussion in Sections I, III, and IV:

- **Section II.A (Quantum Ising Model & QUBO Conversion, Eq. (1))**: Ising Hamiltonian $E(S) = -\sum_{i,j} w_{i,j} s_i s_j - \sum_i h_i s_i$, affine spin-binary bijection $b_i = (s_i + 1)/2$, bidirectional Ising $\leftrightarrow$ QUBO exact energy and minimizer equivalences, symmetry preservation, and finite ground-state existence.
- **Section II.A (Number Partitioning Problem, Eqs. (2)–(3))**: subset-sum discrepancy $D = |\mathrm{SUM}_B - \mathrm{SUM}_A| = |c - 2\sum_j S_j x_j|$, symmetric QUBO matrix $Q_{ii} = S_i(S_i - c)$ and $Q_{ij} = S_i S_j$ ($i \ne j$), exact identity $D^2 = c^2 + 4 X^T Q X$, full connectivity for nonzero weights, global minimization equivalence, complement symmetry, direct zero-field Ising reduction, and the integer parity lower bound $D \ge 1$ for odd total sums (Section III.A).
- **Section II.B (Graph Partitioning & Modularity QUBO, Eqs. (4)–(7))**: weighted modularity $Q = \frac{1}{2m}\sum_{i,j} (A_{ij} - \gamma \frac{k_i k_j}{2m})\delta(c_i, c_j)$, unweighted `SimpleGraph.adjMatrix` bridge, community and cut decompositions, sharp bounds $-1/2 \le Q \le 1 - \gamma / |C| < 1$ with asymptotic sharpness $\sup Q = 1$, one-hot and non-empty group constraints (Eqs. (6)–(7)), Kronecker-product QUBO formulation $M = -X^T(B \otimes I_K)X = -Q$ (Eq. (5)), constrained optimization equivalences, 2-community Ising reduction, and exact quadratic penalty threshold $\lambda > K + \gamma - 1$ for unconstrained QUBO enforcement of Eq. (6).
- **Section II.C (Electrical Modularity)**: complex-impedance edge weight $w(r, x) = |r + \mathrm{i}x|^{-1} = (r^2 + x^2)^{-1/2}$, antitonicity in impedance magnitude, simple electrical grid structure (parallel edges excluded), electrical modularity bounds and QUBO corollaries, boundary-vs-interior average weight dominance (Section III.C), and a concrete 4-bus 2-microgrid witness.

Hardware benchmark timings and empirical optimization plots on Fujitsu Digital Annealer and D-Wave Simulated Annealing in Section III (`paper.md:100-153` — random integer sets of sizes $4000\text{–}6500$, Zachary's Karate Club imported from `NetworkX`, and IEEE 33-/118-bus datasets imported from `PandaPower`) are computational experiments on external datasets not contained in the source text and are outside the scope of formal proof.

## Modules

- `Papers/arxiv_2311_05196/` — root re-export module (`Papers.arxiv_2311_05196`).
- `Papers/arxiv_2311_05196/IsingQubo.lean` — Ising Hamiltonian, binary/spin conversion, and bidirectional QUBO equivalences.
- `Papers/arxiv_2311_05196/NumberPartitioning.lean` — number partitioning discrepancy, QUBO identity (Eqs. (2)–(3)), Ising form, and parity lower bound.
- `Papers/arxiv_2311_05196/Modularity.lean` — weighted modularity (Eq. (4)), sharp bounds, Kronecker QUBO formulation (Eqs. (5)–(7)), 2-community Ising reduction, and exact penalty threshold.
- `Papers/arxiv_2311_05196/ElectricalModularity.lean` — complex-impedance edge weights, `ElectricalGrid` structure, boundary-weight dominance, and 4-bus 2-microgrid witness.

## Formalized Results

| Source reference (`paper.md`) | Lean declaration (`Papers.arxiv_2311_05196.*`) | Mathematical content |
| :--- | :--- | :--- |
| §II.A, Eq. (1) (`paper.md:41-46`) | `isingEnergy`, `spinToBinary`, `binaryToSpin`, `isingEnergy_binaryToSpin`, `ising_min_iff_qubo_min`, `quboEnergy_spinToBinary`, `qubo_min_iff_ising_min` | Ising Hamiltonian, $b_i = (s_i + 1)/2$, bidirectional Ising $\leftrightarrow$ QUBO identities and minimizer equivalence |
| §II.A, Eq. (2) (`paper.md:48-54`) | `totalSum`, `sumA`, `sumB`, `partitionDiff`, `partitionDiff_eq_abs_totalSum_sub_two_mul` | $D = \lvert \mathrm{SUM}_B - \mathrm{SUM}_A \rvert = \lvert c - 2\sum_j S_j x_j \rvert$ |
| §II.A, Eq. (3) (`paper.md:55-61`) | `numPartQuboMatrix`, `isSymm_numPartQuboMatrix`, `numPartQuboMatrix_offDiag_ne_zero`, `partitionDiff_sq_eq_totalSum_sq_add_four_mul_qubo`, `partitionDiff_min_iff_qubo_min` | $D^2 = c^2 + 4 X^T Q X$, symmetry, full connectivity, and exact QUBO minimization equivalence |
| §I & §II.A (`paper.md:27, 48-61`) | `partitionDiff_sq_eq_isingEnergy`, `partitionDiff_sq_eq_sum_sq_add_isingEnergyNoDiag`, `partitionDiff_complBinary` | Fully-connected zero-field Ising model $E(s) = D^2$ and complement symmetry |
| §III.A (`paper.md:104-106`) | `one_le_partitionDiff_of_odd_sum`, `one_le_partitionDiff_sq_of_odd_sum`, `witness_numPart_even_fin_three`, `witness_numPart_odd_fin_three` | Odd-sum integer parity lower bound $D \ge 1$ ($D^2 \ge 1$) and even/odd witnesses |
| §II.B, Eq. (4) (`paper.md:67-73`) | `weightedDegree`, `totalEdgeWeight`, `modularityMatrix`, `modularity`, `modularity_eq_sum_communities`, `modularity_eq_one_sub_inter_sub_null` | Weighted modularity, community-grouped and cut decompositions, unweighted `SimpleGraph` bridge |
| §II.B (`paper.md:73`) | `modularity_le_one`, `modularity_le_one_sub_div_card`, `modularity_lt_one`, `not_modularity_eq_one`, `modularity_disjointEdgesAdj`, `exists_modularity_gt_one_sub`, `neg_half_le_modularity_one`, `modularity_disjointEdgesAdj_one_snd` | Sharp range $-1/2 \le Q \le 1 - \gamma/\lvert C \rvert < 1$, asymptotic sharpness $\sup Q = 1$, lower-bound sharpness $-1/2$ |
| §II.B, Eqs. (5)–(7) (`paper.md:75-92`) | `SatisfiesOneHot`, `SatisfiesNonemptyGroups`, `oneHotEncode`, `isBinaryVector_and_satisfiesOneHot_iff`, `satisfiesNonemptyGroups_oneHotEncode_iff`, `exists_feasible_oneHot_nonempty_iff`, `modularityQuboMatrix`, `modularityQuboObj`, `modularityQuboObj_oneHotEncode`, `modularityQuboObj_min_iff_modularity_max`, `modularityQuboObj_min_nonempty_iff_modularity_max_surj` | Exact bijection between Eqs. (6)–(7) and surjective community maps, $M = -X^T(B \otimes I_K)X = -Q$, constrained minimization equivalence |
| §II.B (`paper.md:75-86`) | `modularity_two_eq_neg_isingEnergy`, `oneHotPenalty`, `oneHotPenalty_eq_qubo_add_card`, `satisfiesOneHot_of_penalizedModularityQubo_min`, `penalizedModularityQubo_min_maximizes_modularity` | 2-community Ising reduction ($K = 2, \gamma = 1$) and exact penalty threshold $\lambda > K + \gamma - 1$ for Eq. (6) |
| §II.C & §III.C (`paper.md:94-99, 128`) | `impedanceWeight`, `impedanceWeight_eq_inv_sqrt`, `impedanceWeight_pos`, `impedanceWeight_anti`, `ElectricalGrid`, `ElectricalGrid.adjMatrix`, `ElectricalGrid.modularity_bounds`, `ElectricalGrid.intraEdgeCount_frac_lt_intraEdgeFraction`, `witness_electricalGrid_four_bus` | Complex impedance weight $\lvert r + \mathrm{i}x \rvert^{-1}$, electrical modularity & QUBO corollaries, boundary-weight dominance, and 4-bus witness |

## Formalization Notes

1. **Supremum versus maximum of modularity (Section II.B, `paper.md:73`, `arXiv:2311.05196`)**: The source prose states *"The maximum value of the modularity is 1."* For every finite nonnegative weighted graph with positive total edge weight $m > 0$ and resolution parameter $\gamma > 0$, modularity satisfies the strict inequality $Q \le 1 - \gamma / |C| < 1$ (`Papers.arxiv_2311_05196.modularity_le_one_sub_div_card`, `Papers.arxiv_2311_05196.modularity_lt_one`, `Papers.arxiv_2311_05196.not_modularity_eq_one`), so the value $1$ is never strictly attained by any finite graph. At the same time, the $K$-edge disjoint matching family attains $Q = 1 - 1/K$ (`Papers.arxiv_2311_05196.modularity_disjointEdgesAdj`, `Papers.arxiv_2311_05196.exists_modularity_gt_one_sub`), confirming that the supremum over finite graphs equals $1$.
2. **Modularity QUBO matrix notation (Section II.B, `paper.md:77-81`, `arXiv:2311.05196`)**: The source uses $Q$ both for the scalar modularity value in Equation (4) and for the $nK \times nK$ quadratic form matrix in Equation (5) ($M = -X^T Q X$). The formalization separates these into the scalar `modularity`, the $n \times n$ matrix `modularityMatrix` ($B_{ij} = \frac{1}{2m}(A_{ij} - \gamma \frac{k_i k_j}{2m})$), and the $nK \times nK$ Kronecker product `modularityQuboMatrix` ($B \otimes I_K$).
