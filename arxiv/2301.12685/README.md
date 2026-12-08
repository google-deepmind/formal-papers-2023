# Distributed Matrix Computations with Low-weight Encodings (`arXiv:2301.12685v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization, proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), of **Distributed Matrix Computations with Low-weight Encodings**
by Anindya Bijoy Das, Aditya Ramamoorthy, David J. Love, and Christopher G. Brinton
(`arXiv:2301.12685v3`).

## Formalization Notes

All main theorems, lemmas, and corollaries of Anindya Bijoy Das, Aditya Ramamoorthy, David J. Love,
and Christopher G. Brinton, *Distributed Matrix Computations with Low-weight Encodings*
(`arXiv:2301.12685v3`), hold as stated under standard Lean axioms. In Appendix B, intermediate
helper Claims 3, 4, and 5(a) omit local index bounds on $\tilde{\delta}_j$ or $\alpha$ in their
subset-covering formulations (while Equation (6), Lemma 1, and Theorem 2 hold unconditionally),
alongside three minor notational discrepancies in displayed definitions and algorithm inputs:

### 1. Appendix B, Claim 3 (`\label{cl:cover}`, `appendix_new.tex`, lines 62–68, `arXiv:2301.12685v3`)

- **Compiled source statement**:
  Claim 3 states without qualification on $\tilde{\delta}_j$:
  > *"Every $\tilde{\mathcal{M}}_j$ covers itself, for $0 \le j \le k_A - \omega_A$."*

  By Definition 2 (`appendix_new.tex`, line 55), $\tilde{\mathcal{M}}_j$ covers itself if
  $\rho_j \ge \tilde{\delta}_j$. The proof of Claim 3 (`appendix_new.tex`, line 67) writes:
  > *"Next from (2), for $1 \le j \le k_A - \omega_A$, we have $\rho_j \ge \tilde{\delta}_j + \omega_B - 2 \ge \tilde{\delta}_j$."*

- **Note**:
  In Equation (2) (`longer_version_for_arxiv.tex`, lines 694–701), for
  $1 \le j \le k_A - \omega_A$ with $\lvert \tilde{\mathcal{M}}_j \rvert = k_B + 1$ and
  $\tilde{\delta}_j \ge 2$, the quantity $\rho_j$ is defined as
  $\rho_j = \min(\omega_B + \tilde{\delta}_j - 2, k_B)$, which is capped at $k_B$. Consequently,
  whenever $\tilde{\delta}_j = k_B + 1$ at a positive index $1 \le j \le k_A - \omega_A$ (which
  arises in Case 2 of Appendix B whenever $\alpha \ge 2$ and $1 \le j \le \alpha - 1$, such as Case
  2b of Corollary 2 on the Example 3 parameters $k_A = 6, k_B = 4, s = 3, \omega_A = \omega_B = 2$),
  one has $\rho_j = k_B < k_B + 1 = \tilde{\delta}_j$, so $\tilde{\mathcal{M}}_j$ does not cover
  itself in isolation. (At $j = 0$, Equation (1) multiplies by $\omega_A \ge 2$, so
  $\rho_0 = \omega_A k_B \ge 2 k_B \ge k_B + 1 = \tilde{\delta}_0$ holds even when
  $\tilde{\delta}_0 = k_B + 1$.)

- **Impact on the paper's main results**:
  None. In Case 2 of Appendix B (`appendix_new.tex`, lines 79–93), classes with
  $\tilde{\delta}_j = k_B + 1$ ($0 \le j \le \alpha - 1$) are grouped together with
  $\tilde{\mathcal{M}}_0$, and Claim 3 is only applied to indices satisfying
  $\tilde{\delta}_j \le k_B$. Thus Lemma 1 and Theorem 2 hold without modification.

- **Lean counterexamples and amended statements (`Papers.arxiv_2301_12685.CoveringClaims` and `Papers.arxiv_2301_12685.WorkerRearrangement`)**:
  - General disproof for $\tilde{\delta}_i = k_B + 1$ at $1 \le i \le k_A - \omega_A$:
    `Papers.arxiv_2301_12685.not_coversItself_of_pos_of_eq_succ`.
  - Concrete Algorithm 2 worker-subset counterexample ($k_A = 6, k_B = 4, s = 3, \omega_A = \omega_B = 2, n = 27$,
    24-worker subset $W = \{0, \dots, 26\} \setminus \{2, 4, 5\}$ of cardinality $k_A k_B = 24$,
    whose rearranged class profile satisfies $\tilde{\delta}_1 = 5$ and $\rho_1 = 4 < 5$ at
    $j = 1 \le k_A - \omega_A$, while still satisfying the Lemma 1 unknown-count bound):
    `Papers.arxiv_2301_12685.claim_cover_worker_counterexample_n27` (together with the explicit
    tuple witness `Papers.arxiv_2301_12685.claim_cover_counterexample_n27`).
  - Sharp amended statements: `Papers.arxiv_2301_12685.claim_cover_itself` (for
    $i \le k_A - \omega_A$ with $\tilde{\delta}_i \le k_B$) and
    `Papers.arxiv_2301_12685.claim_cover_itself_zero` (for $i = 0$ with
    $\tilde{\delta}_0 \le k_B + 1$).

### 2. Appendix B, Claim 4 (`\label{cl:excess}`, `appendix_new.tex`, lines 83–93) and Claim 5(a) (`\label{cl:difference}`, `appendix_new.tex`, lines 103–115, `arXiv:2301.12685v3`)

- **Compiled source statements**:
  Under Case 2 ($\alpha \ge 1$, $\tilde{\delta}_0 = \dots = \tilde{\delta}_{\alpha - 1} = k_B + 1$,
  $\alpha \le \min(\omega_A \omega_B - 1, k_A)$):
  - Claim 4 states: *"For $\alpha \ge 1$, if $\sum_{i = k_A - \omega_A + 1}^{k_A - 1} \tilde{\delta}_i \le (\omega_A - 1) k_B - \alpha$, then (6) is true by setting $\mathcal{U} = \mathcal{U}_{\alpha - 1}$."*
  - Claim 5(a) defines $\kappa = \min \{i \mid \tilde{\delta}_i \le k_B - 1\}$ and states: *"(a) If $\kappa > k_A - \omega_A$, then $\mathcal{U} = \mathcal{U}_{\alpha - 1}$ will cover $\mathcal{V}$ along with itself."*

- **Note**:
  Both proofs (`appendix_new.tex`, lines 90 and 111) evaluate $\sum_{i = 0}^{\alpha - 1} \rho_i$ as
  $\omega_A k_B + (\alpha - 1) k_B$ and treat $\mathcal{U}_{\alpha - 1} = \{\tilde{\mathcal{M}}_0, \dots, \tilde{\mathcal{M}}_{\alpha - 1}\}$
  as a subset of the active range $\{0, \dots, k_A - \omega_A\}$ disjoint from
  $\mathcal{V} = \{\tilde{\mathcal{M}}_{k_A - \omega_A + 1}, \dots, \tilde{\mathcal{M}}_{k_A - 1}\}$,
  which requires $\alpha - 1 \le k_A - \omega_A$, i.e. $\alpha \le k_A - \omega_A + 1$. When valid
  Algorithm 2 parameters satisfy $k_A - \omega_A + 1 < \alpha \le \min(\omega_A \omega_B - 1, k_A)$
  — for instance $(k_A, k_B, s, \omega_A, \omega_B) = (6, 5, 5, 4, 2)$ ($n = 35$, where
  $k_A - \omega_A + 1 = 3$) on the 29-worker subset
  $W = \{0, \dots, 34\} \setminus (\mathcal{M}_5 \cup \{34\})$ with rearranged counts
  $\tilde{\delta} = [6, 6, 6, 6, 5, 0]$ ($\alpha = 4 > 3$, $\sum_{i = 3}^5 \tilde{\delta}_i = 11 \le 11 = (\omega_A - 1) k_B - \alpha$,
  and $\kappa = 5 > 2 = k_A - \omega_A$) — the un-capped set $\mathcal{U}_3 = \{0, 1, 2, 3\}$
  overlaps $\mathcal{V} = \{3, 4, 5\}$ at $i = 3$ and has $\sum_{i \in \mathcal{U}_3} \rho_i = 30 < 35 = \sum_{i \in \mathcal{U}_3} \tilde{\delta}_i + \sum_{j \in \mathcal{V}} \tilde{\delta}_j$,
  so $\mathcal{U}_{\alpha - 1}$ does not satisfy Definition 2 (`CoversDisjoint`) with $\mathcal{V}$.

- **Impact on the paper's main results**:
  None. Whenever $\alpha > k_A - \omega_A + 1$, every active class $0 \le i \le k_A - \omega_A$ has
  $\tilde{\delta}_i = k_B + 1$, so $\sum_{i = 0}^{k_A - \omega_A} \rho_i = k_A k_B$, and capping
  $\mathcal{U}$ to $\mathcal{U}_{\min(\alpha - 1, k_A - \omega_A)}$ establishes both Definition 2
  (`CoversDisjoint`) and Equation (6) unconditionally without assuming
  $\alpha \le k_A - \omega_A + 1$. Thus Lemma 1 and Theorem 2 hold without modification.

- **Lean counterexamples and amended statements (`Papers.arxiv_2301_12685.CoveringClaims` and `Papers.arxiv_2301_12685.WorkerRearrangement`)**:
  - General overlap disproof for $k_A - \omega_A + 1 < \alpha \le k_A$:
    `Papers.arxiv_2301_12685.not_coversDisjoint_of_gt`.
  - Concrete Algorithm 2 worker-subset counterexample ($k_A = 6, k_B = 5, s = 5, \omega_A = 4, \omega_B = 2, n = 35$,
    29-worker subset $W = \mathrm{univ} \setminus (\mathcal{M}_5 \cup \{34\})$ satisfying all
    Algorithm 2, Claim 4, and Claim 5(a) hypotheses with $\alpha = 4 > 3$ and $\kappa = 5 > 2$):
    `Papers.arxiv_2301_12685.claim_excess_difference_worker_counterexample_n35` (and explicit
    tuple witness `Papers.arxiv_2301_12685.claim_excess_difference_counterexample_n35`).
  - Amended statements for $\mathcal{U}_{\alpha - 1}$ under $\alpha \le k_A - \omega_A + 1$:
    `Papers.arxiv_2301_12685.claim_excess_cover` and
    `Papers.arxiv_2301_12685.claim_difference_cover_a`.
  - Unconditional capped-prefix ($\mathcal{U}_{\min(\alpha - 1, k_A - \omega_A)}$) and Equation (6)
    theorems (without $\alpha \le k_A - \omega_A + 1$):
    `Papers.arxiv_2301_12685.claim_excess_eq6` and
    `Papers.arxiv_2301_12685.claim_difference_cover_a_eq6`.

### 3. Minor Notational Notes (`arXiv:2301.12685v3`)

- **Section IV-A, Algorithm 2 (`\label{Alg:New_matmat}`, `longer_version_for_arxiv.tex`, line 598, `arXiv:2301.12685v3`)**:
  The `Input` line of Algorithm 2 prints the two storage fractions as $\gamma_A = \frac{1}{k_A}$ and
  $\gamma_A = \frac{1}{k_B}$, repeating the subscript $\gamma_A$ where $\gamma_B = \frac{1}{k_B}$
  is meant (matching lines 591 and 621, which write $\gamma_B = 1/k_B$; it also writes
  $s \le n - k_A k_B \le \max(k_A, k_B)$, whereas Algorithm 2 and Theorem 2 use $s = n - k_A k_B$).
  The formalization uses the intended storage partitions `k_A` and `k_B` (`matMatSupportA`,
  `matMatSupportB`) and $n = k_A k_B + s$ (`Papers.arxiv_2301_12685.MatrixMatrix`).
- **Appendix B, Definition 2 (`appendix_new.tex`, lines 54–60, `arXiv:2301.12685v3`)**:
  The displayed formula (line 58) for a set of classes $\mathcal{U}$ covering itself and a disjoint
  set $\mathcal{V}$ is printed with an equality sign
  $\sum_{i : \tilde{\mathcal{M}}_i \in \mathcal{U}} \rho_i = \sum_{i : \tilde{\mathcal{M}}_i \in \mathcal{U}} \tilde{\delta}_i + \sum_{j : \tilde{\mathcal{M}}_j \in \mathcal{V}} \tilde{\delta}_j$,
  whereas the inequality $\ge$ is intended and used in every application of Definition 2 in
  Appendix B (Case 1, Claim 4, Claim 5, Case 2b(ii), and Case 2c(ii)). On the Example 3 parameters
  $(k_A, k_B, s, \omega_A, \omega_B) = (6, 4, 3, 2, 2)$ in Case 1 ($\tilde{\delta} = [2, 2, 2, 2, 2, 2]$,
  $c = [4, 4, 4, 5, 5, 5]$, $\mathcal{U} = \{\tilde{\mathcal{M}}_0\}$,
  $\mathcal{V} = \{\tilde{\mathcal{M}}_5\}$), one has $\rho_0 = 6 > 4 = \tilde{\delta}_0 + \tilde{\delta}_5$
  (`Papers.arxiv_2301_12685.coversDisjoint_strict_gt_witness` in
  `Papers.arxiv_2301_12685.CoveringClaims`). Definition 2 is formalized with the intended
  inequality in `Papers.arxiv_2301_12685.CoversDisjoint`.
- **Section IV-A1, Claim 2 (`\label{claim:cyclicB}`, `longer_version_for_arxiv.tex`, lines 646–662, `arXiv:2301.12685v3`)**:
  In the displayed case split for a given class $\mathcal{M}_q$ ($0 \le q \le k_A - 1$, lines
  652–653), the side conditions are printed as $\lvert \mathcal{M}_0 \rvert = k_B$ and
  $\lvert \mathcal{M}_0 \rvert = k_B + 1$ with subscript $0$ instead of $q$ (and similarly
  $\lvert \mathcal{M}_q \rvert$ in lines 687–688 of Equation (1) for the rearranged class
  $\tilde{\mathcal{M}}_0$), whereas the proof of Claim 2 (lines 659 and 661) uses the class
  cardinality $\lvert \mathcal{M}_q \rvert$. On $(k_A, k_B, s, \omega_A, \omega_B) = (6, 4, 3, 2, 2)$
  at $q = 3$ ($\lvert \mathcal{M}_3 \rvert = 4$ while $\lvert \mathcal{M}_0 \rvert = 5$) and
  $\delta = 2$, the minimum unknown count over $2$-worker subsets of $\mathcal{M}_3$ is $6$, whereas
  evaluating the $\lvert \mathcal{M}_0 \rvert = k_B + 1$ branch gives $4 \ne 6$
  (`Papers.arxiv_2301_12685.claim_cyclicB_subscript_zero_discrepancy_n27` in
  `Papers.arxiv_2301_12685.WorkerClasses`). Claim 2 is formalized in terms of
  `(workerClass k_A k_B s q).card` in `Papers.arxiv_2301_12685.claim_cyclicB` and
  `Papers.arxiv_2301_12685.isLeast_card_biUnion_matMatUnknownSupport`.

## Source & Attribution

- **Title**: *Distributed Matrix Computations with Low-weight Encodings*
- **Author(s)**: Anindya Bijoy Das, Aditya Ramamoorthy, David J. Love, Christopher G. Brinton
- **Copyright**: Copyright © 2023 Anindya Bijoy Das, Aditya Ramamoorthy, David J. Love,
  Christopher G. Brinton (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.12685 (`arXiv:2301.12685v3`, submitted 2023-01-30,
  updated 2023-08-22); arXiv cs.IT (2023)longer_version_for_arxiv.tex`,
  `num_exp_arxiv.tex`, and
  `appendix_new.tex`.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2301_12685/` and
  `Papers/arxiv_2301_12685/*.lean`) and companion `README.md` is an AI-generated
  mathematical formalization adapted from the source preprint. No endorsement by or affiliation with
  the original authors or copyright holders is implied.

## Mathematical Scope

All deductive mathematical content of `arXiv:2301.12685v3` is formalized under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`):

1. **Block-column decompositions, encoding weights, recovery threshold, and cyclic windows
   (Sections II and IV-A1)**:
   - Block-column matrix assembly (`assembleBlockCols`) decomposing $\mathbf{A}^T \mathbf{x}$ into
     sub-products $\mathbf{A}_q^T \mathbf{x}$ and $\mathbf{A}^T \mathbf{B}$ into block sub-products
     $\mathbf{A}_u^T \mathbf{B}_v$.
   - Definition 1 on uniform encoding weights $\omega_A$ and $\omega_B$,
     worst-case task-recovery threshold characterization (`GuaranteesTaskRecovery`,
     `isLeast_guaranteesTaskRecovery`), sequential-order task prefixes (`sequentialTaskSet`,
     `IsPrefixTaskSubset`, `GuaranteesSequentialTaskRecovery`), and the partial-computation recovery
     ratio $Q / \Delta \ge 1$ attaining $Q / \Delta = 1$ (and $Q_{\mathrm{seq}} / \Delta = 1$).
   - Cyclic support windows $\mathcal{D}(k, \omega, i) = \{i, i+1, \dots, i+\omega-1\} \bmod k$,
     one-step cyclic shift growth on $\mathbb{Z}/k\mathbb{Z}$, the general cyclic window union
     bound $\lvert \bigcup_{i \in S} \mathcal{D}(k, \omega, i) \rvert \ge \min(\omega + \lvert S \rvert - 1, k)$,
     exact minimum attainment (`isLeast_card_biUnion_cyclicWindow`), and Claim 1.
2. **Polynomial non-vanishing and atomless random encoding coefficients (Sections III–IV)**:
   - Multivariate polynomial non-vanishing over infinite integral domains (`MvPolynomial.funext`),
     finite-grid Schwartz–Zippel existence (`MvPolynomial.schwartz_zippel_totalDegree`),
     almost-sure simultaneous determinant non-vanishing over product measures of independent
     atomless probability distributions (`MeasureTheory.NullSingletonClass`), and an explicit
     $[0, 1]$ uniform measure (`ProbabilityTheory.unitUniformMeasure`) witnessing joint
     non-vacuity.
3. **Low-weight cyclic distributed matrix-vector multiplication (Section III)**:
   - Algorithm 1 with cyclic weight $\omega_A = \min(s + 1, k_A)$ across
     $n = k_A + s$ worker nodes.
   - Theorem 1: Hall's marriage condition on the bipartite equation-unknown
     graph (covering Case 1a $m \le 2s$, Case 1b $m > 2s$, and Case 2 $s \ge k_A$), existence of a
     perfect matching for every $k_A$-worker subset, permutation-specialized unit-determinant
     realization, universal existence of a single low-weight encoding matrix over any infinite field
     simultaneously invertible on all $\binom{n}{k_A}$ surviving-worker subsets, finite-grid
     Schwartz–Zippel existence, almost-sure simultaneous straggler resilience under independent
     atomless real random coefficients (plus `[0, 1]` uniform witnesses), and exact linear-algebraic
     recovery of every $\mathbf{A}_q^T \mathbf{x}$ and of $\mathbf{A}^T \mathbf{x}$.
   - Remark 1, Example 1 and Figure 1 (`\label{ex:matvec}`, $n = 12, k_A = 10, s = 2, \omega_A = 3$),
     the Section III-B heterogeneous worker-to-task partition (`\label{sec:hetero_mv}`, proportional
     time normalization `heteroProcessingTime_eq`, homogeneous specialization, Remark 2 physical
     straggler-count advantage `weaker_straggler_count_advantage`, `heteroWorkerTaskSet`), Corollary 1
     (`\label{cor:matvec}` parts (a) and (b) proved unconditionally over infinite fields and almost
     surely under atomless product measures, including `[0, 1]` witnesses and $Q/\Delta = Q_{\mathrm{seq}}/\Delta = 1$),
     and Example 2 and Figure 2 (`\label{exmpl:hetero}`, $\bar{n} = 7, n = 9, k_A = 7, s = 2$).
4. **Low-weight cyclic distributed matrix-matrix multiplication (Section IV and Appendix B)**:
   - Algorithm 2, residue worker classes $\mathcal{M}_q$ of cardinality
     $k_B$ or $k_B + 1$, Example 4 (`longer_version_for_arxiv.tex` cyclic class-union calculation),
     Claim 2, and exact `IsLeast` unknown-count attainment
     (`isLeast_card_biUnion_matMatUnknownSupport`).
   - Section IV-A2: class rearrangement by non-increasing selected
     worker count $\tilde{\delta}_i$ with smaller class cardinality $|\tilde{\mathcal{M}}_i|$ placed
     first on ties, Equations (1)–(2), and discrete
     summation-by-parts majorization connecting Claim 1 and Claim 2 to $\sum_{i=0}^{k_A - \omega_A} \rho_i$.
   - Appendix B: Definition 2 (`CoversItself`,
     `CoversDisjoint`), Claim 3, Claim 4 (`\label{cl:excess}`, Remark 6 on
     $\omega_A \ge \omega_B$, and `not_claim_excess_nonneg_of_lt` sharpness), Claim 5 (`\label{cl:difference}`
     including derived `alphaPrefixCount` and `kappaThreshold`), and the exhaustive Figure 4 case
     analysis (Case 1 and Cases 2a, 2b(i)–(ii), 2c(i)–(iii) with Equations (7)–(9), and 2d) proving
     Equation (6) and Equation (3).
   - Lemma 1, Corollary 2, Theorem 2
     (`\label{thm:matmat}`: Hall matching, factorized row-wise `(R_A, R_B)` unit-determinant
     realization, universal existence of `(R_A, R_B)` over any infinite field, finite-grid
     Schwartz–Zippel existence, almost-sure simultaneous straggler resilience under independent
     atomless distributions on `ℝ` with `[0, 1]` uniform witnesses, exact bilinear decoding of
     $\mathbf{A}_u^T \mathbf{B}_v$ and $\mathbf{A}^T \mathbf{B}$ from any $k_A k_B$ surviving
     workers, Remark 6 weight-swap symmetry, and WLOG transpose extension for $s \le \max(k_A, k_B)$),
     Example 3 and Figure 3 (`\label{ex:matmat}`, $n = 27, k_A = 6, k_B = 4, s = 3, \omega_A = \omega_B = 2$),
     and Section IV-B Corollary 3 (`\label{cor:matmat}` parts (a) and (b) proved unconditionally and
     almost surely with `[0, 1]` witnesses and $Q/\Delta = Q_{\mathrm{seq}}/\Delta = 1$).
5. **Sparsity preservation, complexity ratios, spectral condition number, and decoding cost
   (Sections V–VI)**:
   - Equation (4): measure-theoretic derivation of the exact non-zero entry
     probability $1 - (1 - \eta)^{\omega}$ for random linear combinations with independent atomless
     coefficients (`prob_randomLinearComb_ne_zero_eq_encodedEntryNonzeroProb`), direct specializations
     to `encodedSubmatrixA`, `matMatEncodedA`, and `matMatEncodedB` (`prob_matMatEncodedA_entry_ne_zero`,
     etc.), joint Bernoulli($\eta$) $\times$ Uniform($[0, 1]$) non-vacuity witness
     (`sparsity_bernoulli_unitInterval_witness`), Bernoulli upper bound $\omega \eta$, and the
     numerical benchmarks $(\eta, \omega) = (0.01, 6)$ and $(0.02, 4)$.
   - Equation (5): per-worker computational complexity speedup ratios over
     dense MDS codes and over the class-based sparse coding scheme (including exact ceiling
     identities `classBasedParamC_eq_one_add_natCeil`, `classBasedMinWeightZeta_eq_sub_natCeil`,
     Remark 3 unboundedness `remark3_ratio_unbounded_fixed_s` and
     `remark3_valid_scheme_ratio_unbounded`, Examples 5 and 6 with strict monotonicity across all
     even $k_A = k_B \ge 6$), Remark 4 $k_B = 1$ specialization
     (`remark4_matvec_kB_one_specialization`), and Section VI-B complexity and expected transmitted
     non-zero entry comparison (`classBasedExpectedTransmittedNonzeros`, $> 20\%$ communication
     reduction).
   - Section V-B: worst-case Euclidean spectral condition number
     $\kappa_{\mathrm{worst}}$ (`Matrix.l2CondNumber`) over all $\binom{n}{\tau}$ surviving-worker
     subsets (invariance under column reorderings via orthogonal permutation similarity, almost-sure
     lower bound $\kappa_{\mathrm{worst}} \ge 1$ and `[0, 1]` non-vacuity witnesses for Algorithm 1
     and Algorithm 2 system matrices, plus heterogeneous $\bar{\kappa}_{\mathrm{worst}}$ via
     `heteroWorstCaseConditionNumber` and the Section VI $\bar{n} = 19$, $n = 30$, $Q = 24$, $s = 6$
     benchmark `section6_matmat_hetero_n19`), per-trial search complexity
     $\binom{n}{\tau}\tau^3$ versus $\binom{n}{\tau}(\mathrm{lcm}(n, k_A) k_B)^3$ (exact cube factor
     `(lcm(n, k_A) / k_A)^3`, strict `<` speedup for $0 < k_A < n$, $k_B = 1$ MV specialization,
     $n^3$ coprime factor, Section VI-A partition counts $\Delta_A = 420$ and $\Delta_A = 270$, and
     $> 100\times$ trial speedups in `section6_trial_speedups`), and Remark 5 central-node decoding
     complexity (strict `<` speedup and $k_B = 1$ MV specialization).

Empirical Amazon Web Services (`t2.small`) cluster execution times and Monte Carlo condition-number
sampling tables (Tables II–VII in Sections V-B and VI) lie outside the scope of deductive
formalization.

## Section-to-Module Mapping

All declarations live inside `namespace Papers.arxiv_2301_12685`.

| Paper Section / Appendix | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section II, Definition 1, Section IV-A1 Claim 1 | `Papers.arxiv_2301_12685.CyclicWindow` | `assembleBlockCols`, `assembleBlockCols_transpose_mulVec`, `assembleBlockCols_transpose_mul`, `encodingWeight`, `HasUniformEncodingWeight`, `GuaranteesTaskRecovery`, `isLeast_guaranteesTaskRecovery`, `sequentialTaskSet`, `IsPrefixTaskSubset`, `GuaranteesSequentialTaskRecovery`, `isLeast_guaranteesSequentialTaskRecovery`, `partialComputationRatio`, `one_le_partialComputationRatio_of_guarantees`, `partialComputationRatio_eq_one_of_isLeast`, `cyclicWindow`, `card_biUnion_cyclicWindow_ge`, `isLeast_card_biUnion_cyclicWindow`, `claim_cyclicA` |
| Sections III–IV random encoding coefficients | `Papers.arxiv_2301_12685.RandomCoefficients` | `exists_eval_forall_ne_zero`, `schwartz_zippel_exists_forall_ne_zero`, `ae_forall_eval_ne_zero`, `ae_prod_pi_forall_eval_ne_zero`, `exists_eval_forall_isUnit_det`, `ae_forall_isUnit_det`, `ae_prod_pi_forall_isUnit_det`, `ae_forall_submatrix_isUnit_det`, `ae_pi_mem_Icc_unitUniformMeasure`, `ae_unitInterval_forall_isUnit_det`, `exists_unitInterval_forall_isUnit_det`, `ae_unitInterval_prod_pi_forall_isUnit_det`, `exists_unitInterval_prod_pi_forall_isUnit_det` |
| Section IV-A2, Equations (1)–(2), Appendix B Remark 6 | `Papers.arxiv_2301_12685.RearrangedClasses` | `perBlockBound`, `rhoZero`, `rhoStep`, `rhoSeq`, `perBlockBound_anti_of_rearranged`, `sum_rhoSeq_le_sum_mul_perBlockBound`, `alg2_weight_swap_symmetry`, `exists_alg2_weights` |
| Appendix B, Definition 2, Claims 3–5 | `Papers.arxiv_2301_12685.CoveringClaims` | `CoversItself`, `CoversDisjoint`, `coversDisjoint_strict_gt_witness`, `claim_cover_itself`, `claim_cover_itself_zero`, `not_coversItself_of_pos_of_eq_succ`, `claim_cover_counterexample_n27`, `claim_excess_nonneg`, `not_claim_excess_nonneg_of_lt`, `claim_excess_cover`, `claim_excess_eq6`, `claim_difference_cover_a`, `claim_difference_cover_a_eq6`, `not_coversDisjoint_of_gt`, `claim_excess_difference_counterexample_n35`, `claim_difference_cover_b_coversDisjoint`, `claim_difference_cover_b`, `alphaPrefixCount`, `kappaThreshold`, `claim_difference_cover_a_of_kappa`, `claim_difference_cover_a_eq6_of_kappa`, `claim_difference_cover_b_of_kappa` |
| Section IV-A2 Equation (3), Appendix B Equations (6)–(9), Figure 4 | `Papers.arxiv_2301_12685.UnknownCountBound` | `sum_delta_le_sum_rhoSeq`, `sum_delta_le_sum_rhoSeq_two` |
| Section III-A, Algorithm 1, Theorem 1, Remark 1, Example 1 (`\label{ex:matvec}`, Figure 1) | `Papers.arxiv_2301_12685.MatrixVector` | `matVecWeight`, `matVecWorkerSupport`, `matVecSystemMatrix`, `encodedSubmatrixA`, `workerMatVecOutput`, `decodeMatVecBlock`, `matvec_hall_condition`, `exists_matvec_matching`, `exists_matvec_systemMatrix_isUnit_det`, `matvec_straggler_resilience_recovery`, `matvec_full_matrix_recovery`, `thm_matvec_exists_universal_encoding`, `thm_matvec_exists_grid_encoding`, `thm_matvec_ae_straggler_resilience`, `thm_matvec_ae_straggler_resilience_unitInterval`, `thm_matvec_unitInterval_witness`, `example1_matvec_n12` |
| Section III-B (`\label{sec:hetero_mv}`, Remark 2), Corollary 1, Example 2 (`\label{exmpl:hetero}`, Figure 2) | `Papers.arxiv_2301_12685.HeterogeneousMatrixVector` | `heteroTotalTasks`, `heteroActiveTasks`, `heteroStragglerTasks`, `heteroWorkerTaskSet`, `heteroTaskIndex`, `heteroProcessingTime_eq`, `homogeneous_specialization`, `weaker_straggler_count_advantage`, `cor_matvec_hetero_resilience`, `cor_matvec_hetero_ae_resilience`, `cor_matvec_hetero_ae_resilience_unitInterval`, `cor_matvec_hetero_unitInterval_witness`, `cor_matvec_hetero_q_div_delta`, `cor_matvec_hetero_ae_q_div_delta`, `example2_hetero_n7` |
| Section IV-A1, Algorithm 2 supports and worker classes, Claim 2, Example 4 | `Papers.arxiv_2301_12685.WorkerClasses` | `matMatSupportA`, `matMatSupportB`, `matMatUnknownSupport`, `workerClass`, `card_workerClass_of_lt`, `card_workerClass_of_ge`, `example4_cyclicA_n27`, `perBlockBound_le_card_biUnion_matMatSupportB`, `claim_cyclicB`, `isLeast_card_biUnion_matMatUnknownSupport`, `claim_cyclicB_subscript_zero_discrepancy_n27` |
| Section IV-A2 rearrangement, Lemma 1, Corollary 2, worker-subset counterexamples | `Papers.arxiv_2301_12685.WorkerRearrangement` | `rearrangeKey`, `rearrangePerm`, `rearrangedDelta`, `rearrangedClassCard`, `newBlocksA`, `lemma_no_of_unknowns_rhoSeq_chain`, `lemma_no_of_unknowns`, `cor_toy_example_eq_provehall`, `cor_toy_example`, `claim_cover_worker_counterexample_n27`, `claim_excess_difference_worker_counterexample_n35` |
| Section IV-A1–A2 Algorithm 2, Theorem 2, Example 3 (`\label{ex:matmat}`, Figure 3) | `Papers.arxiv_2301_12685.MatrixMatrix` | `matMatEncodedA`, `matMatEncodedB`, `workerMatMatOutput`, `matMatSystemMatrix`, `decodeMatMatBlock`, `decodeMatMatMatrix`, `exists_matmat_matching`, `exists_matmat_factorized_isUnit_det`, `matmat_straggler_resilience_recovery`, `matmat_full_matrix_recovery`, `thm_matmat_exists_universal_encoding`, `thm_matmat_exists_grid_encoding`, `thm_matmat_ae_straggler_resilience`, `thm_matmat_ae_straggler_resilience_unitInterval`, `thm_matmat_unitInterval_witness`, `thm_matmat_exists_universal_encoding_of_unordered_weights`, `thm_matmat_exists_universal_encoding_of_s_le_max`, `example3_matmat_n27` |
| Section IV-B, Corollary 3 | `Papers.arxiv_2301_12685.HeterogeneousMatrixMatrix` | `heteroMatMatProcessingTime_eq`, `heteroMatMatTotalTasks_eq`, `cor_matmat_hetero_resilience`, `cor_matmat_hetero_ae_resilience`, `cor_matmat_hetero_ae_resilience_unitInterval`, `cor_matmat_hetero_unitInterval_witness`, `cor_matmat_hetero_q_div_delta`, `cor_matmat_hetero_ae_q_div_delta` |
| Section V-A, Equations (4)–(5), Examples 5–6, Remarks 3–4, Section VI-B communication volume | `Papers.arxiv_2301_12685.SparsityComplexity` | `encodedEntryNonzeroProb`, `linearNonzeroProbApprox`, `prob_randomLinearComb_ne_zero_eq_encodedEntryNonzeroProb`, `prob_encodedSubmatrixA_entry_ne_zero`, `prob_matMatEncodedA_entry_ne_zero`, `prob_matMatEncodedB_entry_ne_zero`, `sparsity_bernoulli_unitInterval_witness`, `example_prob_eta001_w6`, `example_prob_eta002_w4`, `proposedWorkerComplexityFactor`, `denseToProposedComplexityRatio`, `classBasedParamC`, `classBasedMinWeightZeta`, `classBasedComplexityFactor`, `classBasedToProposedComplexityRatio`, `classBasedComplexityFactor_div_proposed_eq`, `remark3_ratio_unbounded_fixed_s`, `remark3_valid_scheme_ratio_unbounded`, `example5_complexity_ratio`, `example6_complexity_ratios`, `example6_ratio_strictMono_even`, `remark4_matvec_kB_one_specialization`, `section6_matmat_complexity_ratio`, `proposedExpectedTransmittedNonzeros`, `classBasedExpectedTransmittedNonzeros`, `section6_expected_transmitted_nonzeros_comparison` |
| Section V-B, Remark 5, Section VI-A–B trial speedups and heterogeneous $\bar{\kappa}_{\mathrm{worst}}$ | `Papers.arxiv_2301_12685.ComplexityBounds` | `worstCaseConditionNumber`, `l2CondNumber_submatrix_eq_of_map_eq`, `subsetConditionNumber`, `worstCaseConditionNumber_eq_sup_survivingSubsets`, `ae_one_le_worstCaseConditionNumber_matVec`, `matVec_worstCaseConditionNumber_unitInterval_witness`, `ae_one_le_worstCaseConditionNumber_matMat`, `matMat_worstCaseConditionNumber_unitInterval_witness`, `heteroWorstCaseConditionNumber`, `section6HeteroCapacities`, `section6_hetero_profile_n19`, `section6_matmat_hetero_n19`, `proposedTrialComplexity`, `lcmPartitionCount`, `lcmSchemeTrialComplexity`, `lcmSchemeTrialComplexity_eq_mul_proposedTrialComplexity`, `proposedTrialComplexity_lt_lcmSchemeTrialComplexity`, `proposedTrialComplexity_matVec`, `lcmSchemeTrialComplexity_matVec`, `section6_lcmPartitionCount_n30_s2`, `section6_lcmPartitionCount_n30_s3`, `section6_trial_speedups`, `proposedDecodingComplexity`, `lcmSchemeDecodingComplexity`, `proposedDecodingComplexity_lt_lcmSchemeDecodingComplexity` |
