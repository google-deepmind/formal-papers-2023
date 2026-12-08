# Optimal Data Distribution for Big-Data All-to-All Comparison using Finite Projective and Affine Planes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.15000v1`, verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

---

## Formalization Notes

**Paper**: Joanne L. Hall, Wayne Kelly, and Yu-Chu Tian, *"Optimal Data Distribution for Big-Data All-to-All Comparison using Finite Projective and Affine Planes"*, `arXiv:2308.15000v1` (https://arxiv.org/abs/2308.15000).

All items below refer strictly to the compiled TeX source of `arXiv:2308.15000v1` (`ATAC.tex` through `\end{document}`, which is the sole version on arXiv; note that `defi`, `thm`, `lem`, and `cor` share a single sequential counter in `ATAC.tex` lines 101–111).

---

### 1. Projective Plane Optimal Storage Limit Column in Table 1 (`07-Affine.tex`, lines 51–75)

- **Source location**: `arXiv:2308.15000v1`, Section 4 (`07-Affine.tex`, lines 37–78, Table 1 `\label{tab:pg}`).
- **Note**: Theorem 8 (`\label{thm:PG}`, `06-Projective.tex` lines 57–74) establishes that the uniform ATAC data distribution constructed from a finite projective plane of order $n$ on $m = n^2 + n + 1$ machines has minimal storage limit $L_{\min}(m) = (n + 1)/(n^2 + n + 1)$. In Table 1 (`07-Affine.tex`), the `Projective L_min(m)` column evaluates $(n + 1)/(n^2 + n + 1)$ for $1 \le n \le 5$ (`2/3`, `3/7`, `4/13`, `5/21`, `6/31`), and Figure 2 (`Graph.tex` line 14) likewise plots `(57, 8/57)` at $n = 7$. However, for every prime-power row $7 \le n \le 31$ (`07-Affine.tex` lines 51–75), Table 1 prints $n/(n^2 + n + 1)$ (`7/57`, `8/73`, `9/91`, `11/133`, `13/183`, `16/273`, `17/307`, `19/381`, `23/553`, `25/651`, `27/757`, `29/871`, `31/993`) in place of $(n + 1)/(n^2 + n + 1)$. By Theorem 4 (`\label{thm:bound}`, `03-Lowerbound.tex` lines 51–57), $L_{\min}(n^2 + n + 1) \ge (n + 1)/(n^2 + n + 1) > n/(n^2 + n + 1)$ for every $n \ge 1$, so $n/(n^2 + n + 1)$ is strictly below the achievable minimum on $n^2 + n + 1$ machines.
- **Compiling Lean counterexample**: `Papers.arxiv_2308_15000.table1_projective_column_discrepancy` and `Papers.arxiv_2308_15000.table1_projective_formula_lt_minStorageLimit` in `Papers/arxiv_2308_15000/Planes.lean` instantiate the projective plane $\mathrm{PG}(2, 7)$ (`PG2Seven = ℙ (ZMod 7) (Fin 3 → ZMod 7)`, $57$ points and $57$ lines, order $n = 7$) and prove that its uniform ATAC distribution achieves `minStorageLimit 57 = 8 / 57`, whereas `(7 : ℝ) / 57 < minStorageLimit 57` and `(7 : ℝ) / 57 ∉ storageLimitSet 57`.
- **Formalized statement**: `Papers.arxiv_2308_15000.minStorageLimit_of_mem_table1Orders` and `Papers.arxiv_2308_15000.table1OptimalEntries_eq_minStorageLimit` in `Papers/arxiv_2308_15000/Planes.lean` verify `minStorageLimit (n ^ 2 + n + 1) = (n + 1) / (n ^ 2 + n + 1)` and `minStorageLimit (n ^ 2 + n) = 1 / n` across all `18` prime-power (and $n = 1$) orders $n \le 31$ in Table 1.

---

### 2. Explicit Incompleteness Condition `k < v` in Lemma 13 (`07-BIBD.tex`, lines 55–61 and 85)

- **Source location**: `arXiv:2308.15000v1`, Section 5 (`07-BIBD.tex`, Definition 11 on lines 5–6, Lemma 12 `\label{lem:1onm}` on lines 31–50, and Lemma 13 `\label{lem:monm}` on lines 55–96).
- **Note**: Definition 11 (`07-BIBD.tex`, lines 5–6) states the incidence axioms of a balanced block design without writing $k < v$, and Lemma 12 (`\label{lem:1onm}`, lines 32 and 50) explicitly includes the complete design case $v = k$ ($m = 1$ machine holding all $v$ data groups, $r = 1$). Lemma 13 (`\label{lem:monm}`, lines 55–61) then states without $k < v$ that any $2\text{-}(v, k, 1)$ design with $r \le \sqrt{m} + 1$ satisfies $k/v = (\lfloor\sqrt{m}\rfloor + 1)/m$, relying on line 85 (*"All BIBD have $v > k$"*) to obtain the strict inequality $v/k < (v - 1)/(k - 1)$. In the complete case $v = k \ge 2$, $m = 1$ and $r = 1 \le \sqrt{1} + 1 = 2$, whereas $k/v = 1 \ne 2 = (\lfloor\sqrt{1}\rfloor + 1)/1$. Making the standard incompleteness condition $k < v$ explicit resolves the convention shift between Lemma 12 and Lemma 13.
- **Compiling Lean counterexample**: `Papers.arxiv_2308_15000.completeThreeBlocks_div_ne_floor_sqrt_add_one_div` in `Papers/arxiv_2308_15000/BlockDesigns.lean` certifies on the complete $2\text{-}(3, 3, 1)$ design `completeThreeBlocks : Fin 1 → Finset (Fin 3)` (both for `BlockIncidence.IsBIBD` and `Finset.IsBIBD`) that $m = 1$, $r = 1 \le \sqrt{1} + 1$, and $3/3 \ne (\lfloor\sqrt{1}\rfloor + 1)/1$.
- **Formalized statement**: `Papers.arxiv_2308_15000.bibd_div_eq_floor_sqrt_add_one_div_of_le` and `Papers.arxiv_2308_15000.bibd_div_eq_floor_sqrt_add_one_div_iff` in `Papers/arxiv_2308_15000/BlockDesigns.lean` prove under `k < v` that $k/v = (\lfloor\sqrt{m}\rfloor + 1)/m \iff r \le \sqrt{m} + 1 \iff (r - 1)^2 \le m$.

---

### 3. Exact vs. Effective Load Balancing on Affine Planes in Corollary 15 (`09-LoadBalance.tex`, lines 17 and 42–44)

- **Source location**: `arXiv:2308.15000v1`, Section 6 (`09-LoadBalance.tex`, lines 15–18, Theorem 14 `\label{thm:dist}` on lines 24–38, and Corollary 15 on lines 40–44).
- **Note**: Lines 15–18 distinguish *load balanced* (every machine performs the exact same number of item comparisons, which requires $m \mid \binom{|U|}{2}$) from *effectively load balanced* (pairwise machine load difference at most $1$). Theorem 14 proves that any ATAC data distribution derived from a $2\text{-}(v, k, 1)$ design with uniform group size $q$ (`|U| = v q`) can be *effectively* load balanced. Corollary 15 then writes that an ATAC computation derived from a projective plane or an affine plane *"can be load balanced"*.
  - On a finite projective plane of order $n$, $m = n^2 + n + 1 = n(n + 1) + 1$ is always odd, so $\gcd(m, 2) = 1$ and $m$ divides $\binom{m q}{2} = \frac{m q(m q - 1)}{2}$ for *every* uniform group size $q \in \mathbb{N}$; hence exact load balancing holds unconditionally.
  - On a finite affine plane of order $n$, $m = n^2 + n = n(n + 1)$ is even while $|U| = n^2 q$, so $(n^2 + n)$ need not divide $\binom{n^2 q}{2}$ for arbitrary $q$ (for example on $\mathrm{AG}(2, 2)$ with $q = 2$, where $m = 6$ machines and $|U| = 8$ items give $\binom{8}{2} = 28$ comparisons and $6 \nmid 28$). Effective load balancing holds unconditionally for every $q$, while exact load balancing holds if and only if $(n^2 + n) \mid \binom{n^2 q}{2}$ (including $q = 1$ for every $n$ and whenever $(n + 1) \mid \binom{q}{2}$).
- **Compiling Lean counterexample**: `Papers.arxiv_2308_15000.ag2_two_q2_not_isLoadBalanced` in `Papers/arxiv_2308_15000/LoadBalance.lean` instantiates $\mathrm{AG}(2, 2)$ (`P = ZMod 2 × ZMod 2`, `L = Configuration.AffinePlaneLine (ZMod 2)`, $6$ machines, $4$ data groups) with $q = 2$ items per group (`U = P × Fin 2`, $8$ items, $28$ comparison tasks) and proves both that a data-local effectively load-balanced schedule exists and that `¬ ∃ sched, IsLoadBalanced sched`.
- **Amended statements**: `Papers.arxiv_2308_15000.projectivePlane_optimal_and_isLoadBalanced`, `Papers.arxiv_2308_15000.affinePlane_optimal_and_isEffectivelyLoadBalanced`, and `Papers.arxiv_2308_15000.affinePlane_exists_isLoadBalanced_iff` in `Papers/arxiv_2308_15000/LoadBalance.lean`.

---

### 4. Minor Prose Parameter and Numerical Typos in Section 5 (`07-BIBD.tex`, lines 19, 106, and 110)

- **Source location**: `arXiv:2308.15000v1`, Section 5 (`07-BIBD.tex`, lines 19, 106, and 110).
- **Note**:
  1. Line 19 writes *"Projective planes are $2\text{-}(n^2+n+1, n, 1)$ designs"*, whereas by Definition 7 (`06-Projective.tex` line 51) each line of a projective plane of order $n$ contains $n + 1$ points, making it a $2\text{-}(n^2 + n + 1, n + 1, 1)$ design.
  2. Line 110 writes the data storage limit of a $2\text{-}(28, 4, 1)$ design ($m = 63$) as `L = 4/26 = 0.142`, whereas $k/v = 4/28 = 1/7 \approx 0.14285$ (which agrees with the printed decimal `0.142` and the plotted coordinate `(63, 4/28)` in Figure 2, `Graph.tex` line 17). Line 106 also rounds the $m = 57$ bound in prose as `L_min = 1/7 = 0.14`, whereas Theorem 4 and Figure 2 (`Graph.tex` lines 8 and 14) give $\min((7 + 1)/57, 1/7) = 8/57 \approx 0.14035 < 1/7$.
- **Compiling Lean counterexamples & amended statements**:
  - `Papers.arxiv_2308_15000.not_isBIBD_lineBlocks_projectivePlane_order` and `Papers.arxiv_2308_15000.isBIBD_lineBlocks_projectivePlane` (`Papers/arxiv_2308_15000/LoadBalance.lean`).
  - `Papers.arxiv_2308_15000.isBIBD_bibd28Blocks`, `Papers.arxiv_2308_15000.storageLimit_bibd28`, `Papers.arxiv_2308_15000.bibd28_four_div_twentyEight_ne_four_div_twentySix`, and `Papers.arxiv_2308_15000.bibd19_bounds_comparison` (`Papers/arxiv_2308_15000/BlockDesigns.lean`).

## Source & Attribution

- **Title**: *Optimal Data Distribution for Big-Data All-to-All Comparison using Finite Projective and Affine Planes*
- **Author(s)**: Joanne L. Hall, Wayne Kelly, Yu-Chu Tian
- **Copyright**: Copyright © 2023 Joanne L. Hall, Wayne Kelly, Yu-Chu Tian (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.15000 (`arXiv:2308.15000v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_15000/` and `Papers/arxiv_2308_15000/*.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint `arXiv:2308.15000v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

Every compiled section of `arXiv:2308.15000v1` (`ATAC.tex` through `\end{document}`, where `defi`, `thm`, `lem`, and `cor` share a single sequential counter) containing mathematical definitions, theorems, lemmas, corollaries, figures, tables, or worked examples is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 1 (`01-Introduction.tex`, `Graph.tex`)**: All-to-All Comparison (ATAC) data distributions (Definition 1), machine load fractions and data storage limit $L(D, \vec{s}) = \max_i (D\vec{s})_i$ (Equation (1), Definition 2), minimal data storage limit $L_{\min}(m)$ on $m$ machines (Definition 3), the Figure 1 optimal `3`-machine, `24`-item distribution achieving $L_{\min}(3) = 2/3$ (Equation (2)), and exact verification of the Figure 2 lower-bound curve on $1 \le m \le 64$.
- **Section 2 (`02-Relatedwork.tex`)**: Qualitative background comparing MapReduce and All-to-All Comparison (no formal mathematical statements).
- **Section 3 (`03-Lowerbound.tex`)**: Matrix characterization of ATAC data locality via nonvanishing of $D^{\mathsf{T}} D$, Lemma 5 (`\label{lem:bound}`, $\max_{1 \le b \le m} \min((b + 1)/m, 1/b) \le L_{\min}(m)$), Lemma 6 (`\label{lem:equiv}`, maximization of $f_m(b) = \min((b + 1)/m, 1/b)$ at $b = \lfloor\sqrt{m}\rfloor$), and Theorem 4 (`\label{thm:bound}`, $\min((\lfloor\sqrt{m}\rfloor + 1)/m,\, 1/\lfloor\sqrt{m}\rfloor) \le L_{\min}(m)$).
- **Section 4 (`06-Projective.tex`, `07-Affine.tex`)**: Finite projective planes `(P, L)` of order $n$ (Definition 7) achieving $L_{\min}(n^2 + n + 1) = (n + 1)/(n^2 + n + 1)$ (Theorem 8), finite affine planes `(P, L)` of order $n$ (Definition 9) achieving $L_{\min}(n^2 + n) = 1/n$ (Theorem 10), residual line deletion from projective to affine planes, infinite prime-power families $\mathrm{PG}(2, p^r)$ and $\mathrm{AG}(2, p^r)$ over `GaloisField p r`, nonexistence of projective and affine planes of order $6$ ($m = 43$ and $m = 42$, proved under standard Lean axioms), the `12` plotted plane coordinates in Figure 2, and all `18` prime-power (and $n = 1$) orders up to $n = 31$ ($m \le 993$) in Table 1 (`\label{tab:pg}`; see `## Formalization Notes` Item 1).
- **Section 5 (`07-BIBD.tex`)**: Balanced incomplete block designs (Definition 11), parameter identities $v r = m k$ and $r(k - 1) = \lambda(v - 1)$ (Equations (7)–(8)), uniform-weight ATAC storage limit $L = k/v$ on $m = v(v - 1)/(k(k - 1))$ machines, Lemma 12 (`\label{lem:1onm}`, $k/v = 1/\lfloor\sqrt{m}\rfloor \iff v \in \{k, k^2, k(2k - 1)\}$ and non-optimality of $v = k(2k - 1)$), Lemma 13 (`\label{lem:monm}`, $k/v = (\lfloor\sqrt{m}\rfloor + 1)/m \iff r \le \sqrt{m} + 1$ for incomplete designs $k < v$; see `## Formalization Notes` Item 2), Fisher-inequality optimality classification ($v \in \{k, k^2, k^2 - k + 1\}$), and explicit constructions of $2\text{-}(13, 3, 1)$ ($m = 26$), $2\text{-}(19, 3, 1)$ ($m = 57$), $2\text{-}(25, 4, 1)$ ($m = 50$), and $2\text{-}(28, 4, 1)$ ($m = 63$) together with the four Figure 2 green triangles (see `## Formalization Notes` Item 4).
- **Section 6 (`09-LoadBalance.tex`)**: Unordered distinct item-pair comparison tasks `ComparisonTask U` of cardinality $\binom{|U|}{2}$, data-local comparison schedules `IsLocalSchedule`, forced single-machine assignment, exact (`IsLoadBalanced`) and effective (`IsEffectivelyLoadBalanced`) load balancing, divisibility necessity $|M| \mid \binom{|U|}{2}$, constructive effective load balancing on every $2\text{-}(v, k, 1)$ design under uniform $q$-item group partitions via Heller–Tompkins total unimodularity and Hoffman–Kruskal integrality (Theorem 14), unconditional exact load balancing on finite projective planes and effective/exact divisibility characterization on finite affine planes (Corollary 15; see `## Formalization Notes` Item 3), and single-machine fault tolerance `IsSingleFailureTolerant`.
- **Section 7 (`10-Conclusion.tex`)**: Concluding remarks and open questions (no new formal statements).

Commented-out `\input` lines in `ATAC.tex` (`04-Formulation.tex`, `05-SmallM.tex`, `08-SolutionExtension.tex`, `11-Bibliography.tex`) are absent from the source archive and excluded from compilation.

---

## Section-to-Module Mapping

| Source File (`arXiv:2308.15000v1`) | Mathematical Content | Lean Module & Key Declarations |
|:--- |:--- |:--- |
| `01-Introduction.tex`, `03-Lowerbound.tex`, `Graph.tex` (line 8) | Definitions 1–3, Equations (1)–(6), Figure 1 (`m = 3`, `L_min(3) = 2/3`), Theorem 4, Lemma 5, Lemma 6, Figure 2 lower-bound curve (`1 ≤ m ≤ 64`) | `Papers/arxiv_2308_15000/StorageLimit.lean`: `IsZeroOneMatrix`, `IsSimplexVec`, `uniformWeights`, `HasPairLocality`, `IsATACMatrix`, `isATACMatrix_iff_hasPairLocality`, `IsATACDistribution`, `machineFraction`, `storageLimit`, `storageLimitSet`, `minStorageLimit`, `lowerBoundTerm`, `max_lowerBoundTerm_le_minStorageLimit`, `max_lowerBoundTerm_eq_natSqrt`, `max_lowerBoundTerm_eq_floor_sqrt`, `lowerBound_le_minStorageLimit`, `lowerBound_le_storageLimit`, `fig1Matrix`, `minStorageLimit_three`, `fig1ItemDistribution_properties`, `fig2LowerBoundCoords_eq_lowerBoundTerm` |
| `06-Projective.tex`, `07-Affine.tex`, `Graph.tex` (line 14) | Definition 7, Theorem 8, Definition 9, Theorem 10, residual deletion, `PG(2, p^r)` & `AG(2, p^r)`, order-`6` nonexistence, Figure 2 black dots, Table 1 (`\label{tab:pg}`, `1 ≤ n ≤ 31`) | `Papers/arxiv_2308_15000/Planes.lean`: `lineIncidenceMatrix`, `projectivePlane_properties`, `projectivePlane_optimal_atac`, `exists_atacDistribution_pg2_galoisField`, `minStorageLimit_sq_add_self_add_one_of_isPrimePow`, `affinePlane_properties`, `affinePlane_optimal_atac`, `residualAffinePlane_optimal_atac`, `exists_atacDistribution_ag2_galoisField`, `minStorageLimit_sq_add_self_of_isPrimePow`, `not_existsFiniteProjectivePlane_six`, `not_existsFiniteAffinePlane_six`, `fig2PlaneDots_eq_minStorageLimit`, `table1OptimalEntries_eq_minStorageLimit`, `table1_projective_column_discrepancy` |
| `07-BIBD.tex`, `Graph.tex` (line 17) | Definition 11, Equations (7)–(16), `2-(v, k, l)` ATAC distributions (`L = k / v`), Lemma 12, Lemma 13, plane optimality classification, `2-(13, 3, 1)`, `2-(19, 3, 1)`, `2-(25, 4, 1)`, `2-(28, 4, 1)`, Figure 2 green triangles | `Papers/arxiv_2308_15000/BlockDesigns.lean`: `bibd_replication_mul_pred_eq`, `bibd_points_mul_replication_eq`, `bibd_one_card_machines_eq`, `bibd_fisher_inequality`, `isATACDistribution_bibd`, `storageLimit_bibd`, `bibd_div_eq_one_div_floor_sqrt_of_cases`, `bibd_div_eq_one_div_floor_sqrt_iff`, `bibd_double_minus_one_lowerBound_lt`, `bibd_div_eq_floor_sqrt_add_one_div_of_le`, `bibd_div_eq_floor_sqrt_add_one_div_iff`, `completeThreeBlocks_div_ne_floor_sqrt_add_one_div`, `bibd_storageLimit_eq_lowerBoundTerm_iff`, `isBIBD_bibd13Blocks`, `isBIBD_bibd19Blocks`, `isBIBD_bibd25Blocks`, `isBIBD_bibd28Blocks`, `fig2BIBDTriangles_achievable` |
| `09-LoadBalance.tex` | Item-pair tasks `ComparisonTask U`, `HoldsItem`, `IsLocalSchedule`, forced single-machine assignment, `machineLoad`, `IsLoadBalanced`, `IsEffectivelyLoadBalanced`, Theorem 14, Corollary 15, `IsSingleFailureTolerant`, joint benchmarks | `Papers/arxiv_2308_15000/LoadBalance.lean`: `ComparisonTask`, `card_comparisonTask`, `HoldsItem`, `IsLocalSchedule`, `machineLoad`, `sum_machineLoad_eq`, `IsLoadBalanced`, `IsEffectivelyLoadBalanced`, `exists_isLoadBalanced_imp_card_dvd`, `isEffectivelyLoadBalanced_and_dvd_iff_isLoadBalanced`, `IsUniformGroupPartition`, `bibd_exists_isEffectivelyLoadBalanced`, `projectivePlane_optimal_and_isLoadBalanced`, `affinePlane_optimal_and_isEffectivelyLoadBalanced`, `affinePlane_exists_isLoadBalanced_iff`, `ag2_two_q2_not_isLoadBalanced`, `IsSingleFailureTolerant`, `bibd_isSingleFailureTolerant`, `bibd_one_not_pairLocal_after_failure`, `fig1_atac_loadBalanced_and_faultTolerant` |
| Umbrella | Re-export of all paper modules | `Papers/arxiv_2308_15000/` |
