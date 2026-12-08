# Matrix Multiplication and Number On the Forehead Communication (`arXiv:2302.11476`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 (`v4.36.0`) formalization of Josh Alman and Jarosław Błasiok, *"Matrix Multiplication and Number On the Forehead Communication"* (`arXiv:2302.11476`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero megatheorem axioms.

Every compiled definition, fact, lemma, proposition, theorem, and corollary in `{main,intro,math}.tex` (excluding the inactive `\iffalse...\fi` block at `math.tex:347-360`) is formalized in `namespace Papers.arxiv_2302_11476` and re-exported from [`Papers/arxiv_2302_11476/`](Papers/arxiv_2302_11476/), including complete unconditional proofs of all cited external pillars used by the paper (the Egorychev–Falikman proof of the van der Waerden permanent conjecture, Fox's quantitative Ruzsa–Szemerédi theorem, Strassen's matrix multiplication subrank lower bound, and Tao's slice-rank / cap-set bound over $\mathbb{F}_3^N$).

## Source & Attribution

- **Title**: *Matrix Multiplication and Number On the Forehead Communication*
- **Author(s)**: Josh Alman, Jarosław Błasiok
- **Copyright**: Copyright © 2023 Josh Alman, Jarosław Błasiok (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11476 (`arXiv:2302.11476v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Reuse

The formalization builds directly on canonical upstream libraries rather than duplicating foundational infrastructure:

- **`Cslib` & `CslibFrontier`**:
  - `Cslib.Tensor`, `Cslib.Tensor.mm`, `Cslib.Tensor.tprod`, `Cslib.Tensor.tpow`, `Cslib.Tensor.Rank`, `Cslib.Tensor.IsRestriction`, and `Cslib.Tensor.indicatorThreeTensor` (`CslibFrontier.Foundations.LinearAlgebra.Tensor.{Basic,Indicator}`)
  - `CslibFrontier.Computability.Circuit.Arithmetic.MatrixMultiplication.{Exponent,StrassenRank}` (`omega` and Strassen tensor-rank bounds)
  - `CslibFrontier.Computability.Communication.NOF.Protocol` and `Cslib.Probability.PMF` (NOF protocol bridge and public-coin randomness)
  - `CslibFrontier.Foundations.Combinatorics.{LovaszSteinCover,Bregman}`, `CslibFrontier.Foundations.Data.Matrix.Permanent.ZeroOne`, `CslibFrontier.Foundations.LinearAlgebra.Matrix.Farkas`, and `CslibFrontier.Foundations.Data.Nat.LogStar`
- **`Mathlib`**: `Matrix.permanent`, `doublyStochastic`, `SimpleGraph`, `ThreeAPFree`, `Real.negMulLog`, `Finset`, `ZMod`, and real analysis/spectral theory.

## Module Structure

| Module | Summary |
| :--- | :--- |
| [`Papers/arxiv_2302_11476/`](Papers/arxiv_2302_11476/) | Top-level entry point re-exporting all 14 submodules |
| [`Defs.lean`](Papers/arxiv_2302_11476/Defs.lean) | Promise problems, colored communication tensors, Kronecker products/powers, independent sets, `Q_zo`, `χ`, injection/permutation problems, `⟨N, N, N⟩`, NOF lift, and tensor rank |
| [`Communication.lean`](Papers/arxiv_2302_11476/Communication.lean) | Deterministic & public-coin 3-party blackboard protocols, `CslibFrontier` NOF protocol bridge, `commComplexity`, and `asympCommComplexity` |
| [`ColoringAndHypergraph.lean`](Papers/arxiv_2302_11476/ColoringAndHypergraph.lean) | `O(1)` public-coin protocol, `CC(I, P) = ⌈log₂ χ(I, P)⌉`, communication hypergraph `H(I)`, Strassen's `Q_zo` lower bound, automorphism symmetry coloring, and `χ(⟨N, N, N⟩)` |
| [`LaserMethod.lean`](Papers/arxiv_2302_11476/LaserMethod.lean) | Block-colored tensors, outer/inner coloring bound, Kronecker block colorings, NOF block decomposition, and the Laser Method upper bound `CC_∞ ≤ (3/2) n - c` |
| [`Alexandrov.lean`](Papers/arxiv_2302_11476/Alexandrov.lean) | Permanent cofactor/derivative API, Lorentz signature Cauchy–Schwarz lemma, and Alexandrov's permanent inequality |
| [`EgorychevFalikman.lean`](Papers/arxiv_2302_11476/EgorychevFalikman.lean) | Complete unconditional proof of the Egorychev–Falikman theorem (van der Waerden permanent conjecture) |
| [`RandomNOF.lean`](Papers/arxiv_2302_11476/RandomNOF.lean) | Counting bounds on NOF permutation problems (Brégman + Egorychev–Falikman) and `Ω(n)` communication lower bound for random NOF problems |
| [`FoxEntropy.lean`](Papers/arxiv_2302_11476/FoxEntropy.lean) | Binary Pinsker inequality, bipartite partition entropy refinement monotonicity, and cell-union entropy drop |
| [`FoxSingleTriple.lean`](Papers/arxiv_2302_11476/FoxSingleTriple.lean) | Fox's single-triple relative entropy increment lemma |
| [`FoxOuterStep.lean`](Papers/arxiv_2302_11476/FoxOuterStep.lean) | Block-wise entropy decomposition and single outer partition refinement step |
| [`FoxSubrank.lean`](Papers/arxiv_2302_11476/FoxSubrank.lean) | Fox's quantitative Ruzsa–Szemerédi theorem, `Q_zo(⟨N, N, N⟩) ≤ O(N² / 2^(c log* N))`, and `CC_NOF ≥ Ω(log* N)` |
| [`SliceRankAndCapSet.lean`](Papers/arxiv_2302_11476/SliceRankAndCapSet.lean) | Slice rank, Tao's Diagonal Lemma, Tao's `𝔽₃^N` cap-set bound, linear lower bound for `Eq_{𝔽₃^N}`, and 3-AP-free protocol upper bound |
| [`AsymptoticSpectrum.lean`](Papers/arxiv_2302_11476/AsymptoticSpectrum.lean) | Subadditive tensor-parameter lower bounds (tensor rank, slice rank, `ω` bounds) and asymptotic-spectrum / identification generalization |
| [`GroupReduction.lean`](Papers/arxiv_2302_11476/GroupReduction.lean) | Promise triangle inequality, intermediate group tensor `T₃`, `(ω - 2) log₂ n ≤ CC(P_NOF, T₃) ≤ ⌈log₂ n⌉`, and NOF-to-group reduction |

## Statement Coverage

| Source item (`math.tex`) | Lean declaration(s) in `Papers.arxiv_2302_11476` |
| :--- | :--- |
| Promise problem (`math.tex:23-25`) | `PromiseProblem` |
| Communication tensor (`math.tex:30-37`) | `PromiseProblem.commTensor`, `PromiseProblem.acceptTensor` |
| Kronecker product (`math.tex:48-54`) | `PromiseProblem.kronecker`, `PromiseProblem.commTensor_kronecker`, `PromiseProblem.kroneckerPow` |
| Injection & permutation problems (`math.tex:66-77`) | `IsInjectionProblem`, `IsPermutationProblem`, `nofLift`, `IsNOFPermutationProblem` |
| Fact (`math.tex:95-97`): `O(1)` randomized protocol | `exists_publicCoin_solves_of_isInjectionProblem`, `exists_const_publicCoin_solves_of_isInjectionProblem` |
| Independent set & proper coloring (`math.tex:103-119`) | `IsIndependentSet`, `indepNum`, `zeroOutSubrank`, `IsProperColoring`, `chromaticNum` |
| Theorem `thm:coloring-is-communication` (`math.tex:123-126`) | `commComplexity_eq_clog_chromaticNum` |
| Definition `def:communication-hypergraph` (`math.tex:148-153`) | `commHypergraphEdges`, `commHypergraphProblem` |
| Fact & Corollary (`math.tex:155-168`): `H(I)` adjacency tensor | `commHypergraph_adjTensor_eq_reindex_mm`, `tendsto_asympZeroOutSubrank_commHypergraph` |
| Theorem `thm:nof-number` (`math.tex:177-183`) | `card_nofPermutationProblems_le`, `card_nofPermutationProblems_ge_factorial`, `card_nofPermutationProblems_ge_exp` (see Formalization Notes) |
| Theorem (`math.tex:186-188`): random NOF lower bound | `random_nof_commComplexity_fraction_le`, `tendsto_random_nof_commComplexity_fraction` |
| Theorem (`math.tex:199-206`): Strassen subrank lower bound | `strassen_zeroOutSubrank_mm_lb`, `strassen_zeroOutSubrank_mm_asymptotic` |
| Definition (`math.tex:209-211`): automorphism group | `TensorAut` |
| Lemma `lem:coloring-from-symmetry` (`math.tex:213-219`) | `chromaticNum_le_of_transitive`, `chromaticNum_le_logb_of_transitive` (see Formalization Notes) |
| Corollary `cor:mat-mult-coloring` (`math.tex:233-239`) | `matMul_chromaticNum_le`, `matMul_chromaticNum_asymptotic` |
| Fact `fct:mat-mult-product` (`math.tex:242-248`) | `kronecker_mmSet_reindex`, `kroneckerPow_mmPromise_reindex` |
| Theorem `thm:laser-method-ub` (`math.tex:252-265`) | `laserMethod_triple_commComplexity_le`, `laserMethod_ub_asymptotic` |
| Lemma `lem:block-coloring` (`math.tex:274-280`) | `BlockColoredTensor.chromaticNum_le_outer_mul_of_inner_le`, `BlockColoredTensor.chromaticNum_le_outer_mul_sup_inner` |
| Fact `fct:block-product` (`math.tex:287-290`) | `BlockColoredTensor.kronecker`, `BlockColoredTensor.outerStructure_kronecker`, `BlockColoredTensor.innerBlock_kronecker` |
| Fact `fct:chromatic-numbers-product` (`math.tex:296-299`) | `chromaticNum_kronecker_le` |
| Lemma `lem:block-perm` (`math.tex:304-311`) | `nofBlockN11_outer_and_inner`, `nofBlock1N1_outer_and_inner`, `nofBlock11N_outer_and_inner` |
| Theorem `thm:subrank-triangle-lb` (`math.tex:380-386`) | `zeroOutSubrank_mm_le_const_mul_logStar`, `zeroOutSubrank_mm_le_logStar` |
| Theorem `thm:ruzsa-szemeredi` (`math.tex:401-404`) | `fox_ruzsa_szemeredi` |
| Proposition `fct:qzo-lb` (`math.tex:426-429`) | `zeroOutSubrank_mm_ge_of_commComplexity_le`, `commComplexity_nof_ge_logStar` |
| Fact `fct:group-promise-hard` (`math.tex:439-449`) | `commComplexity_kroneckerPow_linear_of_submaximal_subrank` |
| Corollary (`math.tex:457-459`): `Eq_{𝔽₃^N}` linear lower bound | `eqGroupProblem`, `commComplexity_eqGroup_zmod3_linear` |
| Fact (`math.tex:465-467`): 3-AP-free protocol upper bound | `commComplexity_eqGroup_le_of_threeAPFree` |
| Theorem `thm:subadditive` (`math.tex:485-492`) | `commComplexity_ge_logb_of_subadditive`, `commComplexity_ge_logb_tensorRank`, `commComplexity_ge_logb_sliceRank`, `commComplexity_nof_ge_of_tensorRank` |
| Definition (`math.tex:529-531`): tensor identification | `IsIdentification` |
| Theorem `thm:asymptspectrum` (`math.tex:533-541`) | `commComplexity_ge_logb_of_asymptoticSpectrum` (see Formalization Notes) |
| Fact (`math.tex:548-550`): `Q_zo` satisfies spectrum premises | `zeroOutSubrank_dsum2`, `zeroOutSubrank_le_of_isIdentification` |
| Fact `fact:triangleineq` (`math.tex:562-564`) | `commComplexity_triangle_le` |
| Fact (`math.tex:580-582`): `T₂ ⊆ T₃` | `mmZModSet_subset_groupT3` |
| Lemma `lem:NOFingroup` (`math.tex:601-603`) | `lem_NOFingroup_lb`, `lem_NOFingroup_ub`, `lem_NOFingroup_ub_pow_two` (see Formalization Notes) |
| Fact `fact:noftogroup` (`math.tex:615-617`) | `commComplexity_nof_ge_groupT3_sub_clog` |

## Formalization Notes

During formalization of `arXiv:2302.11476`, four small constant/sign/boundary discrepancies in the preprint statements were identified, verified by compiling counterexamples under standard Lean axioms, and repaired sharply while preserving all downstream applications:

1. **Lower bound exponent in `thm:nof-number` (`math.tex:181`, `arXiv:2302.11476`)**:
   The preprint states $N^{N^2} e^{-N^2} \le \#P \le N^{N^2}$ for the count $\#P$ of $N \times N$ Latin squares (NOF permutation problems). Since $N! / N^N \approx e^{-N}$ appears twice per square in van Lint–Wilson's Theorem 17.2 lower bound $(N!)^{2N} / N^{N^2}$, the asymptotic lower bound has exponent $-2N^2$ rather than $-N^2$. In fact, Brégman's upper bound already shows $\#P < N^{N^2} e^{-N^2}$ at $N = 5$ (`Papers.arxiv_2302_11476.thm_nof_number_literal_counterexample_five`). We prove both the exact factorial lower bound $(N!)^{2N} / N^{N^2} \le \#P$ (`Papers.arxiv_2302_11476.card_nofPermutationProblems_ge_factorial`) via the Egorychev–Falikman theorem and the sharp exponential corollary $N^{N^2} e^{-2N^2} \le \#P$ (`Papers.arxiv_2302_11476.card_nofPermutationProblems_ge_exp`), which yields the downstream random NOF communication lower bound (`Papers.arxiv_2302_11476.tendsto_random_nof_commComplexity_fraction`) unchanged.

2. **Singleton edge case in `lem:coloring-from-symmetry` (`math.tex:217`, `arXiv:2302.11476`)**:
   The preprint states $\chi(T) \le (|I| / \alpha(T)) \log_2 |I|$ for any automorphism-transitive colored tensor $T = (I, P)$. When $|I| = 1$, $\chi(T) = 1$ while the right-hand side vanishes (`Papers.arxiv_2302_11476.lem_coloring_from_symmetry_counterexample_card_one`). We prove both the unconditional Lovász–Stein upper bound $\chi(T) \le (1 + \ln |I|)\, |I| / \alpha(T)$ for all nonempty $I$ (`Papers.arxiv_2302_11476.chromaticNum_le_of_transitive`) and the literal base-2 bound $\chi(T) \le (|I| / \alpha(T)) \log_2 |I|$ for all $|I| \ge 2$ (`Papers.arxiv_2302_11476.chromaticNum_le_logb_of_transitive`), yielding `cor:mat-mult-coloring` (`Papers.arxiv_2302_11476.matMul_chromaticNum_le`, `Papers.arxiv_2302_11476.matMul_chromaticNum_asymptotic`).

3. **Inequality direction in `thm:asymptspectrum` (`math.tex:536`, `arXiv:2302.11476`)**:
   In the premises of `thm:asymptspectrum`, the preprint writes superadditivity $r(A \oplus B) \ge r(A) + r(B)$ instead of subadditivity $r(A \oplus B) \le r(A) + r(B)$. Under superadditivity alone, $r = Q_{\mathrm{zo}}^2$ satisfies all stated premises while violating $\mathrm{CC}(I, P) \ge \log_2(r(I) / r(P))$ (`Papers.arxiv_2302_11476.thm_asymptspectrum_literal_superadd_counterexample`). With subadditivity $r(A \oplus B) \le r(A) + r(B)$ (matching the proof at `math.tex:543-546` and satisfied by $Q_{\mathrm{zo}}$, proved in `Papers.arxiv_2302_11476.zeroOutSubrank_dsum2`), the lower bound holds verbatim (`Papers.arxiv_2302_11476.commComplexity_ge_logb_of_asymptoticSpectrum`).

4. **Ceiling rounding in `lem:NOFingroup` (`math.tex:602`, `arXiv:2302.11476`)**:
   The deterministic communication complexity $\mathrm{CC}(P_{\mathrm{NOF}}, T_3)$ is a nonnegative integer. At $n = 3$, $\mathrm{CC}(P_{\mathrm{NOF}}, T_3) \ge 2 > \log_2 3$ (`Papers.arxiv_2302_11476.lem_NOFingroup_literal_counterexample_three`). We prove the sharp integer upper bound $\mathrm{CC}(P_{\mathrm{NOF}}, T_3) \le \lceil \log_2 n \rceil$ for all $n \ge 1$ (`Papers.arxiv_2302_11476.lem_NOFingroup_ub`), the literal bound $\le \log_2 n$ whenever $n = 2^m$ (`Papers.arxiv_2302_11476.lem_NOFingroup_ub_pow_two`), the lower bound $(\omega - 2)\log_2 n \le \mathrm{CC}(P_{\mathrm{NOF}}, T_3)$ (`Papers.arxiv_2302_11476.lem_NOFingroup_lb`), and the resulting reduction `fact:noftogroup` (`Papers.arxiv_2302_11476.commComplexity_nof_ge_groupT3_sub_clog`).
