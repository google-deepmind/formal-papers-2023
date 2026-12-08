# Formalization of `arxiv-2311.08018`: *The unitary Cayley graph of a semiring*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Author**: David Dolžan
- **Source**: `arXiv:2311.08018v1` (submitted 2023-11-14)
- **Umbrella module**: `Papers.arxiv_2311_08018` (`Papers/arxiv_2311_08018/`)
- **Axioms**: Verified sorry-free under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)

All paper-specific Lean declarations live in `namespace Papers.arxiv_2311_08018` across the modules
under `Papers/arxiv_2311_08018/`.

## Formalization Notes

Source: David Dolžan, *The unitary Cayley graph of a semiring*, `arXiv:2311.08018v1`.

Each note below documents the exact source statement, a concrete mathematical counterexample or
edge-case clarification, compiling Lean 4 disproofs under the remaining hypotheses (where
applicable), and the sharp repaired theorem.

---

### Note #1 — Remark 3.5 (lines 241–244): Common-Sum Identity Fails for Period $n - m \ge 2$

1. **Source location**: Remark 3.5 (lines 241–244):
   > "In the case (1) of Theorem 3.4, we actually prove that for every $x, y \in S$ there exist
   > paths from both $x$ and $y$ to $x + \gamma = y + \gamma$, where
   > $\gamma = \sum_{u \in S^*} (n - 1) u \in S$."
2. **Counterexample**: Under Theorem 3.4(1)'s hypothesis $m \cdot 1 = n \cdot 1$ with positive
   integers $m < n$, when $n - m \ge 2$ adding a unit to $\gamma$ cycles modulo $n - m$ rather than
   absorbing into $\gamma$. Specifically, for $m = 1 < n = 3$:
   - On $S = \mathbb{Z}/2\mathbb{Z}$, $\Gamma(S) = K_2$ is connected, $1 \cdot 1 = 3 \cdot 1$, and
     $S^* = \{1\}$, yet $\gamma = 2 \cdot 1 = 0$, so $0 + \gamma = 0 \ne 1 = 1 + \gamma$.
   - On the finite commutative entire antiring $S = \mathrm{AdjoinZero}(\mathbb{Z}/2\mathbb{Z})$
     ($|S| = 3$, $S^* = \{1\}$), $\Gamma(S)$ is connected and $1 \cdot 1 = 3 \cdot 1$, yet
     $\gamma = \mathrm{of}(0)$, so $0 + \gamma = \mathrm{of}(0) \ne \mathrm{of}(1) = 1 + \gamma$.
3. **Compiling Lean disproofs** (`Papers/arxiv_2311_08018/Diameter.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.not_forall_add_gamma_eq_zmod_two`
   - `Papers.arxiv_2311_08018.SimpleGraph.not_forall_add_gamma_eq_adjoinZero_zmod_two`
4. **Sharp amended theorem** (`Papers/arxiv_2311_08018/Diameter.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.edist_common_gamma_of_pred_nsmul_one_eq`: strengthening
     $m \cdot 1 = n \cdot 1$ to additive stabilization $(n - 1) \cdot 1 = n \cdot 1$ ($n \ge 2$,
     i.e. $m = n - 1$) over any semiring $S$ with finite $S^\times$ and connected $\Gamma(S)$
     ensures $(u : S) + \gamma = \gamma$ for all $u \in S^\times$, giving $x + \gamma = y + \gamma$
     and distances at most $(n - 1) |S^\times|$ from both $x$ and $y$. (Note: Theorem 3.4(1) itself
     holds unconditionally as stated without Remark 3.5, proved in
     `Papers.arxiv_2311_08018.SimpleGraph.ediam_unitaryCayley_le_of_nsmul_one_eq`.)

---

### Note #2 — Theorem 3.7(1) (lines 264–270, 284–288): Disconnected Matrix Graph for Period $n - m \ge 2$

1. **Source location**: Theorem 3.7(1) (lines 264–270; proof at lines 284–288):
   > "Let $k \ge 2$ be an integer and let $S$ be a semiring such that $\Gamma(S)$ is a connected
   > graph. (1) If there exist positive integers $m < n$ such that $m \cdot 1 = n \cdot 1$ in $S$,
   > then $\mathrm{diam}(\Gamma(M_k(S))) \le 2 k (n - 1) |S^*|$."
2. **Counterexample**: The proof at line 285 invokes Remark 3.5 to obtain a single uniform $\gamma$
   with $A_{ij} + \gamma = B_{ij} + \gamma$ across all $(i, j)$. On the 3-element commutative entire
   antiring $S = \mathrm{AdjoinZero}(\mathbb{Z}/2\mathbb{Z})$ with $m = 1 < n = 3$, $\Gamma(S)$ is
   connected, $1 \cdot 1 = 3 \cdot 1$, and $|S^*| = 1$. By Theorem 2.1, every unit of $M_k(S)$ is a
   permutation matrix $P_\sigma$, whose $i$-th row sum is $1 = \mathrm{of}(1)$ for every row $i$.
   Adding or subtracting matrix units therefore changes the $\mathbb{Z}/2\mathbb{Z}$-parity of every
   row sum simultaneously. Taking $A = E_{00} + E_{10}$ (row sums $1, 1$ in $\mathbb{Z}/2\mathbb{Z}$)
   and $B = E_{00} + \mathrm{of}(0) E_{10}$ (row sums $1, 0$ in $\mathbb{Z}/2\mathbb{Z}$), $A$ and
   $B$ lie in distinct connected components of $\Gamma(M_k(S))$ for every $k \ge 2$, so
   $\mathrm{ediam}(\Gamma(M_k(S))) = \infty > 4 k = 2 k (3 - 1) |S^*|$.
3. **Compiling Lean disproof** (`Papers/arxiv_2311_08018/MatrixDiameter.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.not_connected_and_ediam_eq_top_matrix_adjoinZero_zmod_two`
4. **Sharp amended theorem** (`Papers/arxiv_2311_08018/MatrixDiameter.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.ediam_unitaryCayley_matrix_le_of_pred_nsmul_one_eq` (and
     `diam` counterpart
     `Papers.arxiv_2311_08018.SimpleGraph.diam_unitaryCayley_matrix_le_of_pred_nsmul_one_eq`):
     strengthening to $(n - 1) \cdot 1 = n \cdot 1$ ($n \ge 2$) repairs the bound sharply, with
     equality achieved on `DiameterBoundSemiring r`
     (`Papers.arxiv_2311_08018.DiameterBoundSemiring.ediam_unitaryCayley_matrix`). Part (2) and the
     "Moreover" lower bound of Theorem 3.7 hold unconditionally as stated
     (`Papers.arxiv_2311_08018.SimpleGraph.ediam_unitaryCayley_matrix_le_two_mul`,
     `Papers.arxiv_2311_08018.SimpleGraph.mul_ediam_unitaryCayley_le_matrix`).

---

### Note #3 — Theorem 3.9 (lines 319–334): Missing Nontriviality Hypothesis

1. **Source location**: Theorem 3.9 (lines 319–334):
   > "Let $S$ be a semiring and $k \ge 2$. Then $\mathrm{girth}(\Gamma(M_k(S))) \le 4$. Moreover:
   > (1) If there exist $u, v \in S^*$ such that $u + v \in S^* \setminus \{u, v\}$ then
   > $\mathrm{girth}(\Gamma(M_k(S))) = 3$; (2) otherwise, if $S$ is an entire additively cancellative
   > antiring, then $\mathrm{girth}(\Gamma(M_k(S))) = 4$."
2. **Counterexample**: The proof at line 330 chooses a permutation matrix $P \ne I$ to form the
   $4$-cycle $P \sim 0 \sim I \sim I + P \sim P$. On the trivial semiring $S = \mathbb{Z}/1\mathbb{Z}$
   (`ZMod 1`, where $0 = 1$), $S$ is an entire additively cancellative antiring with no units
   $u, v \in S^*$ satisfying $u + v \in S^* \setminus \{u, v\}$, yet $|M_k(S)| = 1$ so $P = I = 0$,
   $\Gamma(M_k(S))$ is edgeless, and its extended girth is $\infty$ (`⊤`, `girth = 0`), giving a
   counterexample to both $\mathrm{girth}(\Gamma(M_k(S))) \le 4$ and
   $\mathrm{girth}(\Gamma(M_k(S))) = 4$ for every $k$.
3. **Compiling Lean disproofs** (`Papers/arxiv_2311_08018/GirthClique.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.egirth_unitaryCayley_matrix_zmod_one`
   - `Papers.arxiv_2311_08018.SimpleGraph.girth_unitaryCayley_matrix_zmod_one`
   - `Papers.arxiv_2311_08018.SimpleGraph.not_egirth_unitaryCayley_matrix_zmod_one_le_four`
4. **Sharp amended theorems** (`Papers/arxiv_2311_08018/GirthClique.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.egirth_unitaryCayley_matrix_le_four` and
     `Papers.arxiv_2311_08018.SimpleGraph.egirth_unitaryCayley_matrix_eq_four_of_isCancelAdd`
     (adding `[Nontrivial S]`), together with
     `Papers.arxiv_2311_08018.SimpleGraph.egirth_unitaryCayley_matrix_eq_three_of_exists_units_add`
     (where $u + v \ne u$ already forces `Nontrivial S` without an extra binder).

---

### Note #4 — Theorem 3.13 Lower Bound (lines 404, 411–413): Trivial Collapse, Binomial-Exponent Typo, and Missing Unit-Sum Hypothesis

1. **Source location**: Theorem 3.13 (line 404; proof at lines 411–413):
   > "Let $S$ be a finite entire antiring and $k \ge 2$. Then
   > $\alpha(\Gamma(M_k(S))) \ge |S|^{k^2} - \sum_{i=0}^k \binom{k}{i} (-1)^i (|S|^{k-i} - 1)^k +
   > \frac{1}{2}\left(\left(1 + |S^*|^{2k}\right)^k + \left(1 - |S^*|^{2k}\right)^k\right) - 1$."
2. **Counterexamples (three independent failure modes)**:
   - **(4a) Trivial semiring (`ZMod 1`, $k = 2$)**: $W_0 = W_1 = \{0\}$ are not disjoint when $0 = 1$;
     $\alpha(\Gamma(M_2(\mathbb{Z}/1\mathbb{Z}))) = 1$, whereas the formula evaluates to $1 - 0 + 1 = 2$.
   - **(4b) Binomial-exponent typo ($|S^*|^{2k}$ instead of $|S^*|^k$)**: line 413 claims
     $\sum_{i=1}^{\lfloor k/2 \rfloor} |S^*|^{2 i k} \binom{k}{2i} =
     \frac{1}{2}((1 + |S^*|^{2k})^k + (1 - |S^*|^{2k})^k) - 1$, substituting $y = |S^*|^{2k}$ instead
     of $y = |S^*|^k$ into $\sum_{i=1}^{\lfloor k/2 \rfloor} \binom{k}{2i} y^{2i}$ (which produces
     $|S^*|^{4 i k}$). On the 4-element Boolean group semiring $S = \mathbb{B}[\mathbb{Z}/2\mathbb{Z}]$
     ($|S| = 4, |S^*| = 2, k = 2$), the printed bound equals $49 + 256 = 305 > 256 = |M_2(S)|$,
     exceeding the total number of vertices in $M_2(S)$.
   - **(4c) Missing unit-sum exclusion (`¬ ∃ u, v ∈ S^*, u + v ∈ S^* \ {u, v}`)**: even for nontrivial
     $S$ and with the corrected exponent $|S^*|^k$, when two units sum to a unit distinct from both,
     adding a monomial unit can map one matrix in $W_m$ to a distinct matrix in $W_m$, destroying
     independence. On $S = \mathrm{AdjoinZero}(\mathbb{Z}/5\mathbb{Z})$ ($|S| = 6, |S^*| = 4$) at
     $k = 2$, the exponent-corrected bound gives $|W_0| + |S^*|^4 = 121 + 256 = 377$, whereas
     $M_2(S) \setminus W_0$ ($1175$ matrices) partitions into $235$ vertex-disjoint $5$-cliques,
     forcing $\alpha(\Gamma(M_2(S))) \le 121 + 235 = 356 < 377$.
3. **Compiling Lean disproofs** (`Papers/arxiv_2311_08018/Independence.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.not_printed_lower_bound_unitaryCayley_matrix_zmod_one`
   - `Papers.arxiv_2311_08018.SimpleGraph.not_printed_exp_bound_monoidAlgebra_boolSemifield_zmod_two`
   - `Papers.arxiv_2311_08018.SimpleGraph.not_repaired_exp_bound_without_unit_sum_adjoinZero_zmod_five`
4. **Sharp amended theorems** (`Papers/arxiv_2311_08018/Independence.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.indepNum_unitaryCayley_matrix_ge_zeroRowOrCol_sum`:
     unconditional $W_0$ inclusion–exclusion lower bound over every finite entire antiring.
   - `Papers.arxiv_2311_08018.SimpleGraph.indepNum_unitaryCayley_matrix_ge_of_not_exists_units_add`
     (and `ℤ` sum form
     `Papers.arxiv_2311_08018.SimpleGraph.indepNum_unitaryCayley_matrix_ge_of_not_exists_units_add_int`):
     under `[Nontrivial S]`, corrected exponent $|S^*|^k$, and
     `¬ ∃ u v : Sˣ, IsUnit ((u : S) + v) ∧ (u : S) + v ≠ u ∧ (u : S) + v ≠ v`, the full lower
     bound holds (verified in the multi-unit regime $|S^*| = 2$ on $\mathbb{B}[\mathbb{Z}/2\mathbb{Z}]$
     via `Papers.arxiv_2311_08018.SimpleGraph.sixty_five_le_indepNum_monoidAlgebra_boolSemifield_zmod_two`,
     and specializing to the exact printed formula when `Subsingleton Sˣ` in
     `Papers.arxiv_2311_08018.SimpleGraph.indepNum_unitaryCayley_matrix_ge_of_subsingleton_units`).

---

### Note #5 — Theorem 3.13 Upper Bound (lines 405, 415): Collapse of Finite Cancellative Antirings

1. **Source location**: Theorem 3.13 ("Moreover" clause, line 405; proof at line 415):
   > "Let $S$ be a finite entire antiring and $k \ge 2$... Moreover, if $S$ is an entire additively
   > cancellative antiring, then $\alpha(\Gamma(M_k(S))) \le |S|^{k^2} - k! |S^*|^k$."
2. **Counterexample**: Every finite left-cancellative zero-sum-free additive monoid is trivial
   (`subsingleton_of_finite_of_isLeftCancelAdd_of_isZeroSumFree`), so every finite additively
   cancellative antiring $S$ has $|S| = 1$ (e.g. $S = \mathbb{Z}/1\mathbb{Z}$). When $|S| = 1$ and
   $k \ge 2$, $\alpha(\Gamma(M_k(S))) = 1$, while $|S|^{k^2} - k! |S^*|^k = 1 - k! \le -1$ in $\mathbb{Z}$
   (and $0$ under truncated subtraction in $\mathbb{N}$), because distinct permutations do not yield
   distinct matrices over a trivial semiring. Thus the inequality fails on every finite entire
   additively cancellative antiring, and simply adjoining `[Nontrivial S]` to `[Fintype S]` +
   `[IsCancelAdd S]` + `[IsZeroSumFree S]` would be vacuous (`False`).
3. **Compiling Lean disproofs** (`Papers/arxiv_2311_08018/Independence.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.not_indepNum_le_of_finite_isCancelAdd` (universal disproof
     over all finite additively cancellative entire antirings for all $k \ge 2$)
   - `Papers.arxiv_2311_08018.SimpleGraph.not_upper_bound_unitaryCayley_matrix_zmod_one`
4. **Sharp amended theorems** (`Papers/arxiv_2311_08018/Independence.lean`):
   - `Papers.arxiv_2311_08018.SimpleGraph.indepNum_unitaryCayley_matrix_le_of_add_unit_cancel` (and
     `Papers.arxiv_2311_08018.SimpleGraph.minDegree_unitaryCayley_matrix_eq_of_add_unit_cancel`):
     over any nontrivial finite entire antiring $S$ ($k \ge 2$) whose unit shifts are
     fixed-point-free ($x + u \ne x$) and right-cancellative ($x + u = x + v \implies u = v$), the
     minimum degree of $\Gamma(M_k(S))$ is $k! |S^*|^k$ and
     $\alpha(\Gamma(M_k(S))) \le |S|^{k^2} - k! |S^*|^k$, jointly satisfied with the repaired lower
     bound on $S = \mathrm{AdjoinZero}(\mathbb{Z}/2\mathbb{Z})$ for all $k \ge 2$
     (`Papers.arxiv_2311_08018.SimpleGraph.repaired_bounds_unitaryCayley_matrix_adjoinZero_zmod_two`).
   - `Papers.arxiv_2311_08018.SimpleGraph.enatCard_neighborSet_zero_unitaryCayley_matrix` and
     `Papers.arxiv_2311_08018.SimpleGraph.le_enatCard_neighborSet_unitaryCayley_matrix`: over any
     (infinite) nontrivial entire additively cancellative antiring $S$ (such as $\mathbb{N}$),
     $|N(0)| = k! |S^*|^k$ and $|N(A)| \ge k! |S^*|^k$ in $\mathbb{N} \cup \{\infty\}$ for every
     $A \in M_k(S)$.

---

### Note #6 — Example 3.2 (lines 195–198, 208): Non-Regularity Threshold $n \ge 2$

In Example 3.2, the truncated semiring $S = \{0, 1, \ldots, n\}$ (`TruncatedNat n`) has connected
unitary Cayley graph with diameter $n$ for every integer $n \ge 1$. Following Example 3.3, the
source paper remarks (line 208) that none of the graphs in Examples 3.1 and 3.2 are regular. At the
edge case $n = 1$, however, $\Gamma(\mathrm{TruncatedNat}\ 1) \cong K_2$ is $1$-regular.
Non-regularity holds for all $n \ge 2$ (where $\deg(0) = 1 < 2 = \deg(1)$), and is formalized at
this exact threshold in
`Papers.arxiv_2311_08018.TruncatedNat.not_isRegularOfDegree_unitaryCayley`.

## Source & Attribution

- **Title**: *The unitary Cayley graph of a semiring*
- **Author(s)**: David Dolžan
- **Copyright**: Copyright © 2023 David Dolžan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.08018v1 (`arXiv:2311.08018v1`, submitted 2023-11-14)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the companion `README.md` constitute an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Supporting Infrastructure (`PaperLib`)

- `PaperLib.Algebra.Semiring.AntiringMatrix`: entrywise zero-sum-freeness of matrix spaces, collapse
  of finite left-cancellative zero-sum-free additive monoids, collapse of complete orthogonal
  idempotents over entire semirings, monomial matrix units `diag(d) * P_σ`, the Dolžan–Oblak
  characterization of invertible matrices over commutative zero-sum-free semirings, and the
  monomial-unit bijection and cardinality formula `|(Matrix n n S)ˣ| = |n|! * |Sˣ|^|n|` over
  arbitrary entire zero-sum-free semirings.
- `PaperLib.Combinatorics.SimpleGraph.UnitaryCayley`: `ℕ∞`-valued extended clique and independence
  numbers (`SimpleGraph.ecliqueNum`, `SimpleGraph.eindepNum`), the unitary Cayley graph
  `SimpleGraph.unitaryCayley S` of an additive-multiplicative carrier, ring and `ZMod n`
  specializations, scalar-matrix induced graph embeddings
  `unitaryCayley S ↪g unitaryCayley (Matrix n n S)`, and two-sided unit-sum walk decompositions and
  `edist` bounds.

## Module Map & Theorem Correspondence

Unless noted as `PaperLib`, all declarations in the table below reside inside
`namespace Papers.arxiv_2311_08018`.

| Source item (`arXiv:2311.08018v1`) | Module | Primary Lean declarations |
|:--- |:--- |:--- |
| Theorem 2.1 (lines 168–174) | `Diameter.lean` + `PaperLib` | `Matrix.isUnit_iff_exists_completeOrthogonalIdempotents_permMatrix` (`PaperLib`), `Matrix.isUnit_iff_exists_isDiag_isUnit_orthogonal_permMatrix` |
| Example 3.1 (lines 189–192, 208) | `PaperLib` + `Diameter.lean` | `SimpleGraph.unitaryCayley_nat_connected` (`PaperLib`), `SimpleGraph.ediam_unitaryCayley_nat` (`PaperLib`), `SimpleGraph.not_isRegularOfDegree_unitaryCayley_nat` |
| Example 3.2 (lines 195–198, 208; Note #6) | `Diameter.lean` | `TruncatedNat`, `TruncatedNat.connected_unitaryCayley`, `TruncatedNat.ediam_unitaryCayley`, `TruncatedNat.diam_unitaryCayley`, `TruncatedNat.not_isRegularOfDegree_unitaryCayley` |
| Example 3.3 (lines 201–204) | `Diameter.lean` | `BoolDualNumbers`, `BoolDualNumbers.isUnit_iff_eq_one`, `BoolDualNumbers.edist_one_x`, `BoolDualNumbers.not_connected_unitaryCayley`, `BoolDualNumbers.ediam_unitaryCayley` |
| Theorem 3.4 (lines 214–223) | `Diameter.lean` | `SimpleGraph.ediam_unitaryCayley_le_of_nsmul_one_eq`, `SimpleGraph.diam_unitaryCayley_le_of_nsmul_one_eq`, `SimpleGraph.ediam_unitaryCayley_le_two_of_isUnit_add`, `SimpleGraph.diam_unitaryCayley_le_two_of_isUnit_add` |
| Remark 3.5 (lines 241–244; Note #1) | `Diameter.lean` | `SimpleGraph.not_forall_add_gamma_eq_zmod_two`, `SimpleGraph.not_forall_add_gamma_eq_adjoinZero_zmod_two`, `SimpleGraph.edist_common_gamma_of_pred_nsmul_one_eq` |
| Example 3.6 (lines 252–256) | `MatrixDiameter.lean` | `DiameterBoundSemiring`, `DiameterBoundSemiring.x_ne_zero`, `DiameterBoundSemiring.natCast_self_add`, `DiameterBoundSemiring.edist_zero_x`, `DiameterBoundSemiring.ediam_unitaryCayley`, `DiameterBoundSemiring.diam_unitaryCayley`, `DiameterBoundSemiring.ediam_unitaryCayley_one` |
| Theorem 3.7 (lines 264–274; Note #2) | `MatrixDiameter.lean` | `SimpleGraph.not_connected_and_ediam_eq_top_matrix_adjoinZero_zmod_two`, `SimpleGraph.ediam_unitaryCayley_matrix_le_of_pred_nsmul_one_eq`, `SimpleGraph.ediam_unitaryCayley_matrix_le_two_mul`, `SimpleGraph.mul_ediam_unitaryCayley_le_matrix` |
| Example 3.8 (lines 305–311) | `MatrixDiameter.lean` | `DiameterBoundSemiring.ediam_unitaryCayley_matrix`, `DiameterBoundSemiring.diam_unitaryCayley_matrix`, `DiameterBoundSemiring.ediam_unitaryCayley_matrix_one` |
| Theorem 3.9 (lines 319–334; Note #3) | `GirthClique.lean` | `SimpleGraph.not_egirth_unitaryCayley_matrix_zmod_one_le_four`, `SimpleGraph.egirth_unitaryCayley_matrix_le_four`, `SimpleGraph.egirth_unitaryCayley_matrix_eq_three_of_exists_units_add`, `SimpleGraph.egirth_unitaryCayley_matrix_eq_four_of_isCancelAdd` |
| Example 3.10 (lines 341–357) | `GirthClique.lean` | `Matrix.boolGirthThreeA`, `Matrix.boolGirthThreeU`, `SimpleGraph.exists_cycle_boolGirthThree`, `SimpleGraph.egirth_unitaryCayley_matrix_boolSemifield_eq_three`, `SimpleGraph.egirth_unitaryCayley_matrix_fin_two_boolSemifield` |
| Theorem 3.11 (lines 366–387) | `GirthClique.lean` | `SimpleGraph.ecliqueNum_unitaryCayley_le_matrix_fin`, `SimpleGraph.ecliqueNum_unitaryCayley_matrix_eq`, `SimpleGraph.cliqueNum_unitaryCayley_matrix_eq` |
| Remark 3.12 (lines 391–393) | `GirthClique.lean` | `SimpleGraph.three_le_ecliqueNum_unitaryCayley_matrix_boolSemifield`, `SimpleGraph.ecliqueNum_unitaryCayley_boolSemifield_lt_matrix` |
| Theorem 3.13 (lines 402–416; Notes #4–#5) | `Independence.lean` | `Matrix.card_zeroRowOrColFinset`, `SimpleGraph.indepNum_unitaryCayley_matrix_ge_zeroRowOrCol_sum`, `SimpleGraph.not_printed_lower_bound_unitaryCayley_matrix_zmod_one`, `SimpleGraph.not_printed_exp_bound_monoidAlgebra_boolSemifield_zmod_two`, `SimpleGraph.not_repaired_exp_bound_without_unit_sum_adjoinZero_zmod_five`, `SimpleGraph.indepNum_unitaryCayley_matrix_ge_of_not_exists_units_add`, `SimpleGraph.not_indepNum_le_of_finite_isCancelAdd`, `SimpleGraph.indepNum_unitaryCayley_matrix_le_of_add_unit_cancel`, `SimpleGraph.repaired_bounds_unitaryCayley_matrix_adjoinZero_zmod_two` |
| Example 3.14 (lines 420–496) | `Independence.lean` | `SimpleGraph.indepNum_mul_maxDegree_add_card_edgeFinset_le`, `SimpleGraph.isNIndepSet_boolFinTwoIndepFinset`, `SimpleGraph.card_edgeFinset_and_maxDegree_induce_ne_boolAllOnes`, `SimpleGraph.indepNum_unitaryCayley_matrix_fin_two_boolSemifield` |

See `## Formalization Notes` for detailed explanations and compiling counterexamples for Notes #1–#6.
