# Formalization of `arXiv:2310.17520`: *On the Nontrivial Extremal Eigenvalues of Graphs*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of:

> Wenbo Li and Shiping Liu, *On the nontrivial extremal eigenvalues of graphs*, Discrete
> Mathematics **348** (2025), `arXiv:2310.17520`.

Staged informal source: `main.tex`.

## Formalization Notes

Source audited: `main.tex` (Wenbo Li and Shiping Liu, *On the
nontrivial extremal eigenvalues of graphs*).

Each entry below follows the 4-point Formalization notes: (1) exact source location,
(2) mathematical explanation of the counterexample satisfying all remaining hypotheses,
(3) compiling Lean disproof committed in `Papers/arxiv-2310.17520/`, and (4) sharp repaired
theorem(s).

---

### Note 1 — Proposition 1 (`main.tex` lines 144–151): Missing Positive-Degree Guard in Quotient Form

1. **Source location**: `main.tex`, Section 2, Proposition 1 (lines 144–151):
   > Let $G = (V, E)$ be a finite graph. For any nonzero function $f$ on $V$ satisfying
   > $\sum_{u \in V} f(u) d_u = 0$, we have
   > $$\frac{\sum_{\{u,v\}\in E} |f(u) - f(v)|}{\sum_{u \in V} |f(u)| d_u} \geq \frac{1}{2} h.$$
2. **Counterexample**: Let $G = K_2 \sqcup K_1$ on $V = \mathrm{Fin}\,2 \oplus \mathrm{Fin}\,1$
   with unique edge $\{\mathrm{inl}(0), \mathrm{inl}(1)\}$, and let $f$ be the indicator function
   of the isolated vertex $\mathrm{inr}(0)$ ($f(\mathrm{inl}(0)) = f(\mathrm{inl}(1)) = 0$,
   $f(\mathrm{inr}(0)) = 1$). Then $f \neq 0$ and $\sum_{u \in V} f(u) d_u = 0 \cdot 1 + 0 \cdot 1
   + 1 \cdot 0 = 0$. However, both $\sum_{\{u,v\} \in E} |f(u) - f(v)| = 0$ and
   $\sum_{u \in V} |f(u)| d_u = 0$ vanish (making the quotient $0 / 0$, which evaluates to $0$ in
   Lean and is undefined in $\mathbb{R}$), whereas $h(G) = 1$ (the only cut with positive volume on
   both sides splits the two vertices of $K_2$, giving $|\partial S| / \min(1, 1) = 1$), so
   $0 \not\geq \frac{1}{2} h(G) = \frac{1}{2}$.
3. **Lean 4 counterexample and formalization**:
   `Papers.arxiv_2310_17520.not_forall_sum_edgeFinset_abs_sub_div_ge_half_cheegerConstant` in
   `Papers/arxiv_2310_17520/EigenfunctionBounds.lean`.
4. **Formalization**:
   - Quotient form with explicit positive-degree hypothesis `(hdeg : ∀ v : V, 0 < G.degree v)`:
     `Papers.arxiv_2310_17520.sum_edgeFinset_abs_sub_div_ge_half_cheegerConstant` (guaranteeing strictly
     positive denominator $\sum_{u \in V} |f(u)| d_u > 0$ for every $f \neq 0$).
   - Unconditional cleared-denominator multiplicative form valid on *all* finite graphs (including
     graphs with isolated vertices):
     `Papers.arxiv_2310_17520.half_cheegerConstant_mul_sum_abs_le_sum_edgeFinset_abs_sub`.

---

### Note 2 — Cheeger Inequality (`main.tex` lines 153–158): Missing $|V| \geq 2$ and Positive-Degree Guards

1. **Source location**: `main.tex`, Section 2, Cheeger inequality (lines 153–158):
   > Let $G = (V, E)$ be a finite graph. We have $2h \geq 1 - \mu_2 \geq \frac{1}{2} h^2$.
2. **Counterexamples**:
   - **Order $|V| < 2$**: On the $1$-vertex graph $K_1 = (\bot : \mathrm{SimpleGraph}\;(\mathrm{Fin}\,1))$,
     $|V| = 1$, so the normalized adjacency matrix is $1 \times 1$ and has no second eigenvalue
     $\mu_2$.
   - **Isolated vertex with $|V| \geq 2$**: On $G = K_2 \sqcup K_1$ ($|V| = 3 \geq 2$), the
     normalized symmetric adjacency matrix is $\mathrm{diag}(\bigl[\begin{smallmatrix}0 & 1\\ 1 & 0\end{smallmatrix}\bigr], [1])$
     (corresponding to $I - \mathcal{L}$ where the isolated vertex contributes eigenvalue $0$ to
     $\mathcal{L}$ and hence $1$ to $I - \mathcal{L}$), so its sorted eigenvalues are
     $\mu_1 = 1, \mu_2 = 1, \mu_3 = -1$, giving $1 - \mu_2 = 0$. Meanwhile $h(K_2 \sqcup K_1) = 1$,
     so $\frac{1}{2} h^2 = \frac{1}{2} > 0 = 1 - \mu_2$.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2310_17520.singleton_normSymmAdjMatrix_charpoly_natDegree` (`|V| = 1` spectrum size) in
     `Papers/arxiv_2310_17520/EigenfunctionBounds.lean`.
   - `Papers.arxiv_2310_17520.not_forall_half_cheegerConstant_sq_le_one_sub_normAdjEigenvalue_one` (`K_2 \sqcup K_1`
     lower-bound failure) in `Papers/arxiv_2310_17520/EigenfunctionBounds.lean`.
4. **Formalization**:
   - Two-sided inequality under `(hcard : 2 ≤ Fintype.card V)` and `(hdeg : ∀ v : V, 0 < G.degree v)`:
     `Papers.arxiv_2310_17520.cheegerConstant_two_sided_normAdjEigenvalue_one` in
     `Papers/arxiv_2310_17520/EigenfunctionBounds.lean` (with the upper bound
     `SimpleGraph.one_sub_normAdjEigenvalue_one_le_two_mul_cheegerConstant` proved under
     `2 ≤ Fintype.card V` alone, and `SimpleGraph.Connected.cheegerConstant_sq_div_two_le` deriving
     positive degrees automatically from `G.Connected` and `2 ≤ Fintype.card V`).

---

### Note 3 — Theorem 1 (`main.tex` lines 40–46): Singleton Connected Graph $|V| = 1$

1. **Source location**: `main.tex`, Section 1, Theorem 1 (lines 40–46):
   > Let $G = (V, E)$ be a finite connected graph. Then we have
   > $$1 + \mu_{n-1} \geq \frac{(1 - \mu_2)^2}{2h^2}\left(\sqrt{1 + \frac{h^2}{1 - \mu_2}} - 1\right)^2.$$
2. **Counterexample**: The $1$-vertex edgeless graph $K_1 = (\bot : \mathrm{SimpleGraph}\;(\mathrm{Fin}\,1))$
   is finite and connected, yet $n = |V| = 1 < 2$: neither $\mu_2$ nor $\mu_{n-1}$ exists in the
   $1$-element spectrum, and $h(K_1) = 0$ so the denominator $2h^2 = 0$ vanishes.
3. **Lean 4 counterexample and formalization**:
   `Papers.arxiv_2310_17520.singleton_connected_cheegerConstant_denom_eq_zero` in
   `Papers/arxiv_2310_17520/EigenfunctionBounds.lean`.
4. **Formalization**:
   `Papers.arxiv_2310_17520.Connected.one_add_normAdjEigenvalue_penultimate_ge` in
   `Papers/arxiv_2310_17520/EigenfunctionBounds.lean` adds `(hcard : 2 ≤ Fintype.card V)`, under
   which $0 < h(G)$ and $0 < 1 - \mu_2$ hold for every connected graph, guarding all denominators
   and radicands. Sharpness at $|V| = 2$ is verified on $K_2$ in
   `Papers.arxiv_2310_17520.penultimate_bound_top_fin_two_witness`.

---

### Note 4 — Theorem 3 (`main.tex` lines 298–308): Singleton $0$-Regular Vertex-Transitive Graph

1. **Source location**: `main.tex`, Section 4, Theorem 3 (lines 298–308):
   > Let $G$ be a finite connected vertex-transitive graph and $\mu$ a simple eigenvalue of its
   > normalized adjacency matrix. Then $\mu = \frac{2k}{d} - 1$ where $0 \leq k \leq d$ is an
   > integer and $d$ is the degree of $G$.
2. **Counterexample**: On $K_1 = (\bot : \mathrm{SimpleGraph}\;(\mathrm{Fin}\,1))$, $G$ is finite,
   connected, vertex-transitive, and $0$-regular ($d = 0$). Its random-walk matrix $D^{-1}A = [0]$
   has simple eigenvalue $\mu = 0$ and its symmetric normalized adjacency matrix $I - \mathcal{L} = [1]$
   has simple eigenvalue $\mu = 1$. Yet for $0 \leq k \leq 0$ we have $k = 0$, where $2k / d - 1$
   has division by $d = 0$ (and under $0 / 0 = 0$ evaluates to $-1 \notin \{0, 1\}$).
3. **Lean 4 counterexample and formalization**:
   `Papers.arxiv_2310_17520.singleton_vertexTransitive_simple_eigenvalue_counterexample` in
   `Papers/arxiv_2310_17520/VertexTransitive.lean`.
4. **Formalization**:
   `Papers.arxiv_2310_17520.IsVertexTransitive.exists_int_eq_two_mul_div_sub_one_of_simple` and
   `Papers.arxiv_2310_17520.IsVertexTransitive.exists_int_eq_two_mul_div_maxDegree_sub_one` in
   `Papers/arxiv_2310_17520/VertexTransitive.lean` add `(hcard : 2 ≤ Fintype.card V)` (which on a
   connected regular graph implies $d \geq 1 > 0$).

---

### Note 5 — Corollary 3 (`main.tex` lines 314–327): Fails for $|G| \leq 2$ ($G \cong \mathbb{Z}/2\mathbb{Z}$ and $|G| = 1$)

1. **Source location**: `main.tex`, Section 4, Corollary 3 (lines 314–327):
   > Let $(G, S)$ be a finite connected Cayley graph with a finite group $G$ and a generating set
   > $S$. Assume that $G$ is a simple group or the size $|G|$ is odd. Let
   > $-1 < \mu_n \leq \mu_{n-1} \leq \dots \leq \mu_2 \leq \mu_1 = 1$ be the eigenvalues of its
   > normalized adjacency matrix where $n = |G|$. Denote by $h$ its edge-expansion. Then we have
   > $1 + \mu_n \geq \frac{(\sqrt{3}-1)^2}{8} h^2$ and
   > $1 + \mu_n \geq 2\left(\sqrt{1 + \frac{1-\mu_2}{4}} - 1\right)^2$.
   In the proof (line 326), the authors write: *"If $G$ is a simple group or the size $|G|$ is odd,
   then such a homomorphism $G \to \{\pm 1\}$ must be trivial otherwise there will be a subgroup of
   $G$ of index $2$."*
2. **Counterexamples**:
   - **Simple group of order $2$**: Take $G = \mathrm{Multiplicative}(\mathrm{ZMod}\,2) \cong C_2$
     and $S = \{g\}$ where $g$ is the non-identity element. Then $G$ is a **simple group**, $S$
     generates $G$, and $\mathrm{Cay}(G, S) \cong K_2$ is finite and connected. However, the
     isomorphism $\chi : C_2 \xrightarrow{\sim} \{\pm 1\}$ has kernel $\{1\}$ (which is a normal
     subgroup of the simple group $C_2$!) of index $2$. Consequently, $\mathrm{Cay}(G, S) \cong K_2$
     is **bipartite** with $\mu_2 = \mu_n = -1$ (violating $-1 < \mu_n$) and $h = 1$, so
     $1 + \mu_n = 0$ while $\frac{(\sqrt{3}-1)^2}{8} h^2 = \frac{(\sqrt{3}-1)^2}{8} > 0$ and
     $2\bigl(\sqrt{1 + \frac{1 - (-1)}{4}} - 1\bigr)^2 = 2(\sqrt{3/2} - 1)^2 > 0$ — **both**
     inequalities fail strictly.
   - **Odd-order group of order $1$**: Take $G = \mathrm{Unit}$ ($|G| = 1$, which is odd) and
     $S = \emptyset$. Then $S$ generates $G$ and $\mathrm{Cay}(G, S) \cong K_1$ is connected, yet
     $n = |G| = 1 < 2$ so $\mu_2$ does not exist and $\mu_n = \mu_1 = 1$.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2310_17520.zmod_two_mulCayley_bipartite_counterexample` in
     `Papers/arxiv_2310_17520/VertexTransitive.lean` and
     `Papers.arxiv_2310_17520.zmod_two_mulCayley_spectralGap_counterexample` in
     `Papers/arxiv_2310_17520/SpectralGapCorollaries.lean` (counterexample to non-bipartiteness, $-1 < \mu_n$,
     and both lower bounds on $\mathrm{Multiplicative}(\mathrm{ZMod}\,2)$).
   - `Papers.arxiv_2310_17520.unit_mulCayley_odd_card_counterexample` in
     `Papers/arxiv_2310_17520/VertexTransitive.lean` (odd-order $|G| = 1$ boundary).
4. **Formalization**:
   Adding the sharp order lower bound `(hcard : 3 ≤ Fintype.card G)` rules out both $|G| = 1$ and
   $|G| = 2$, ensuring every homomorphism $\chi : G \to \{\pm 1\}$ is trivial
   (`Papers.arxiv_2310_17520.eq_one_of_monoidHom_units_int`). Under `(hcard : 3 ≤ Fintype.card G)`, we prove
   non-bipartiteness and $-1 < \mu_n$ (rather than assuming $-1 < \mu_n$) in
   `Papers.arxiv_2310_17520.mulCayley_not_isBipartite_and_normAdjEigenvalue_last_eq_penultimate`, and establish
   both spectral-gap bounds in
   `Papers.arxiv_2310_17520.mulCayley_cheegerConstant_sq_le_one_add_normAdjEigenvalue_last` and
   `Papers.arxiv_2310_17520.mulCayley_two_mul_sqrt_gap_sq_le_one_add_normAdjEigenvalue_last`. Sharpness at
   $|G| = 3$ is verified on $\mathrm{Multiplicative}(\mathrm{ZMod}\,3)$ in
   `Papers.arxiv_2310_17520.zmod_three_mulCayley_witness`, and intended-domain non-vacuity on a non-abelian
   even-order simple group ($|A_5| = 60$) is verified in
   `Papers.arxiv_2310_17520.alternatingGroup_five_mulCayley_gap_witness`.

---

### Editorial & Domain Notes (No Extra Theorem Binders Required)

- **Corollary 2 (`main.tex` line 270) and Section 4 prose (`main.tex` line 297)**:
  the source text has a cross-reference typo referring to Theorem 1 via label `1` (which is Lemma 1)
  rather than label `25`. Moreover, both inequalities of Corollary 2 actually hold for *all* finite
  graphs with $2 \leq |V|$ (even disconnected graphs or graphs with isolated vertices), and are
  proved at that full generality in
  `Papers.arxiv_2310_17520.two_mul_sqrt_gap_sq_le_one_add_normAdjEigenvalue_penultimate` and
  `Papers.arxiv_2310_17520.sqrt_three_sub_one_sq_div_eight_mul_cheegerConstant_sq_le`.
- **Corollary 1 (`main.tex` lines 49–59)**: Does not assume connectedness in the
  source, and indeed holds unconditionally for all finite non-bipartite vertex-transitive graphs
  (since $\neg G.\mathrm{IsBipartite}$ implies $|V| \geq 3$ and $d \geq 2$, and when $G$ is
  disconnected both $h(G) = 0$ and $1 - \mu_2 = 0$ make the $\min$ bounds reduce to $0 \leq 1 + \mu_n$).
- **Lemma 4 (`main.tex` lines 223–227)**: Over $\mathbb{R}$, the radicand
  $1 - \frac{1+\mu}{1-\mu_2}$ is nonnegative iff $1 + \mu \leq 1 - \mu_2$ (established explicitly in
  `Papers.arxiv_2310_17520.Connected.radicands_nonneg_of_one_add_le`, and strictly satisfied wherever Lemma 4 is
  invoked in the proof of Theorem 1 since $1 + \mu_n \leq 1 + \mu_{n-1} < (1 - \mu_2)/2$), while
  `Papers.arxiv_2310_17520.Connected.sqrt_sub_mul_sqrt_le_degInner_abs` holds with zero extra binders.

## Source & Attribution

- **Title**: *On the nontrivial extremal eigenvalues of graphs*
- **Author(s)**: Wenbo Li, Shiping Liu
- **Copyright**: Copyright © 2023 Wenbo Li, Shiping Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.17520v2 (`arXiv:2310.17520v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Canonical Carriers

### Layer 3 — Reusable Spectral Graph Infrastructure (`PaperLib.Combinatorics.SpectralGraph`)

- `PaperLib/Combinatorics/SpectralGraph/NormalizedAdjacency.lean`
  (`PaperLib/Combinatorics/SpectralGraph/NormalizedAdjacency`):
  - Degree-weighted inner product `SimpleGraph.degInner`, seminorm `SimpleGraph.degNorm`, unit
    constant vector `SimpleGraph.degConstVec`, random-walk normalized adjacency matrix
    `SimpleGraph.normWalkMatrix` ($D^{-1}A$), symmetric normalized adjacency matrix
    `SimpleGraph.normSymmAdjMatrix` ($I - \mathcal{L} = D^{-1/2} A D^{-1/2}$), and sorted
    descending spectrum `SimpleGraph.normAdjEigenvalue` ($\mu_1 \geq \mu_2 \geq \dots \geq \mu_n$,
    $0$-indexed on `Fin (Fintype.card V)`).
  - Spectral similarity $D^{-1}A = D^{-1/2}(I - \mathcal{L})D^{1/2}$, edge-difference/sum quadratic
    forms, multiplicity of $1$ (`normAdjEigenvalue_one_eq_one_iff`), bipartite characterization of
    $-1$ (`normAdjEigenvalue_last_eq_neg_one_iff`), Rayleigh bounds, and isolated-vertex reduction
    (`normAdjEigenvalue_induce_posDegree`).
- `PaperLib/Combinatorics/SpectralGraph/NormalizedCheeger.lean`
  (`PaperLib/Combinatorics/SpectralGraph/NormalizedCheeger`):
  - Vertex-set volume `SimpleGraph.vol`, cut size `SimpleGraph.edgeCutCount`, edge expansion
    `SimpleGraph.edgeExpansion`, nontrivial cut family `SimpleGraph.cheegerCuts`, and normalized
    Cheeger constant (conductance) `SimpleGraph.cheegerConstant`.
  - Discrete coarea formula, Chung's weighted-median `ℓ¹` coarea inequality, and the two-sided
    normalized Cheeger inequality $\frac{1}{2} h(G)^2 \leq 1 - \mu_2 \leq 2 h(G)$.

### Layer 4 — Paper Formalization (`Papers/arxiv-2310.17520/`)

- `Papers/arxiv_2310_17520/`: top-level umbrella module.
- `Papers/arxiv-2310.17520/EigenfunctionBounds.lean`: Sections 1–3 — edge-energy identities
  (Lemma 1), mean-zero `ℓ¹` coarea bound (Proposition 1), two-sided Cheeger inequality, product
  eigenfunction `ℓ¹`-energy bound (Lemma 2), eigenfunction modulus projection bounds (Lemmas 3–4),
  the quantitative penultimate lower bound $1 + \mu_{n-1} \geq \frac{(1-\mu_2)^2}{2h^2}
  (\sqrt{1 + h^2/(1-\mu_2)} - 1)^2$ (Theorem 1), its universal single-quantity corollaries
  (Corollary 2), compiling disproofs for Formalization notes 1–3, and witnesses on $K_2$, $K_3$, and $C_5$.
- `Papers/arxiv_2310_17520/VertexTransitive.lean`: Section 4 — vertex-transitive regularity and
  automorphism equivariance (reusing `SimpleGraph.IsVertexTransitive`), rationality
  $\mu = \frac{2k}{d} - 1$ of simple eigenvalues on connected vertex-transitive graphs (Theorem 3),
  simple-eigenvalue dichotomy on non-bipartite vertex-transitive graphs, elimination of non-trivial
  simple eigenvalues on connected Cayley graphs (`SimpleGraph.mulCayley`) of simple (`IsSimpleGroup`)
  or odd-order groups of order $\geq 3$, compiling disproofs for Formalization notes 4–5, and Cayley witnesses
  on $\mathrm{Multiplicative}(\mathrm{ZMod}\,3)$ and $\mathrm{alternatingGroup}(\mathrm{Fin}\,5)$.
- `Papers/arxiv-2310.17520/SpectralGapCorollaries.lean`: Sections 1 & 4 — unconditional lower
  spectral-gap bounds on $1 + \mu_n$ for all finite non-bipartite vertex-transitive graphs
  (Corollary 1, without connectedness), $2/d$-free lower bounds for connected Cayley graphs of
  finite simple or odd-order groups with $|G| \geq 3$ (Corollary 3), inequality counterexample on
  $\mathrm{Multiplicative}(\mathrm{ZMod}\,2)$, disconnected witness on $K_3 \sqcup K_3$, and
  end-to-end intended-domain witnesses on $C_5$ and the non-abelian even-order simple group
  $A_5 = \mathrm{alternatingGroup}(\mathrm{Fin}\,5)$ ($|A_5| = 60$).
- `## Formalization Notes`: 4-point documentation of the five degenerate boundary cases
  ($K_2 \sqcup K_1$, $K_1$, $\mathrm{Multiplicative}(\mathrm{ZMod}\,2)$, and $\mathrm{Unit}$) with
  exact compiling Lean disproofs and adjusted formulations.
