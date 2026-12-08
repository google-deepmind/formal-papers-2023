# Fragmenting any Parallelepiped into a Signed Tiling (`arXiv:2307.07900`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This file records mathematical statement qualifications identified during the Lean 4 formalization
of Joseph Doolittle and Alex McDonough, *Fragmenting any Parallelepiped into a Signed Tiling*
(`arXiv:2307.07900`, `main.tex`). All headline theorems of the paper
— Theorem 3.7, Lemma 6.2, Theorem 5.29, Corollary 3.10, and Corollary 7.2 — hold unconditionally
for every invertible real matrix $M$ and generic direction $\mathbf{w}$ and are proved in that full
generality in `MainTheorem.lean`. Each entry below concerns an intermediate proposition, lemma, or
concrete example and is backed by a compiling witness under the paper's standing assumptions
($0 < r$, $0 < k$, $\det(M) \neq 0$, `IsGenericDirection M w`).

---

### 1. Proposition 5.10 (`main.tex:1013-1019`)

**Source statement**: For fixed $\tau \in \binom{[r+k]}{r-1}$ (resp. $\gamma \in \binom{[r+k]}{r+1}$)
and $\mathbf{z} \in \mathbb{Z}^{r+k}$, the relative interior of $\mathrm{proj}(F)$ (resp.
$\overline{\mathrm{proj}}(F)$) is the same for all $F \in \mathbf{F}(\mathbf{z}, \tau)$ (resp.
$F \in \overline{\mathbf{F}}(\mathbf{z}, \gamma)$), equal to the open parallelepiped spanned by
$\{\mathbf{c}_i : i \in \tau\}$ (resp. $\{\mathbf{c}_i : i \in \widehat{\gamma}\}$).

**Issues**:
1. *Singular fragments*: If a fragment $S_{\tau \cup \{j\}}(M)$ is singular ($\det S_{\tau \cup \{j\}}(M) = 0$),
   then $\Pi(S_{\tau \cup \{j\}}(M)) = \emptyset$ by Definition 2.1 (`main.tex:468`), so the
   corresponding facet $F = \widetilde{\mathcal{F}}(\mathbf{z}, \tau \cup \{j\}, j, s)$ is empty
   and its projected relative interior is $\emptyset$, which disagrees with the nonempty open
   parallelepiped when the columns $\{\mathbf{c}_i : i \in \tau\}$ are linearly independent.
2. *Column block typo in the $\gamma$ formula*: The second displayed formula (`main.tex:1018`)
   prints $\mathbf{c}_i$ (top-block columns in $\mathbb{R}^r$) instead of $\overline{\mathbf{c}}_i$
   (negated bottom-block columns in $\mathbb{R}^k$). Even when $r = k$, the vectors
   $\mathbf{c}_i$ and $\overline{\mathbf{c}}_i$ generate distinct parallelepipeds in $\mathbb{R}^k$.

**Formalized counterexamples**:
- `Papers.arxiv_2307_07900.counterexample_prop_sameproj_singular_fragment` (`Errata.lean`):
  $r = k = 1$, $M = I_2$, generic $\mathbf{w} = (1, 1)^\top$, $\tau = \emptyset$, $\mathbf{z} = \mathbf{0}$,
  where the fragment $S_{\{1\}}(M)$ is invertible (projected relative interior $\{0\}$) while
  $S_{\{2\}}(M)$ is singular (facet is $\emptyset$).
- `Papers.arxiv_2307_07900.counterexample_prop_sameproj_gamma_col_block` (`Errata.lean`):
  $r = k = 2$, invertible diagonal $4 \times 4$ matrix $M = \mathrm{diag}(1, 1, -1, -2)$, generic
  $\mathbf{w} = (1, 1, 1, 1)^\top$, $\gamma = \{1, 2, 3\}$, and $\mathbf{z} = \mathbf{0}$, where the
  nonsingular-fragment facet $F = \widetilde{\mathcal{F}}(\mathbf{0}, \{1, 2\}, 3, 0) \in
  \overline{\mathbf{F}}(\mathbf{0}, \gamma)$ has projected relative interior equal to the open
  parallelepiped spanned by $\{\overline{\mathbf{c}}_i : i \in \widehat{\gamma}\}$ and distinct
  from that spanned by $\{\mathbf{c}_i : i \in \widehat{\gamma}\}$.

**Repair**: Assume $\det(S_{\tau \cup \{j\}}(M)) \neq 0$ (resp. $\det(S_{\gamma \setminus \{j\}}(M)) \neq 0$)
for the facet under consideration, and replace $\mathbf{c}_i$ by $\overline{\mathbf{c}}_i$ in the
$\overline{\mathbf{F}}(\mathbf{z}, \gamma)$ formula (`intrinsicInterior_projFirst_facetSet_of_mem_facetGroupTau`
and `intrinsicInterior_projLast_facetSet_of_mem_facetGroupGamma` in `Facets.lean`).

---

### 2. Section 5.3 Translation Sign (`main.tex:1070, 1279`) and Lemma 5.13 (`main.tex:1080-1085`)

**Source statements**:
1. By Definition 5.2 (`main.tex:867`), for $j \in \sigma = \tau \cup \{j\}$
   we have $\widetilde{\mathcal{F}}(\mathbf{z}, \tau \cup \{j\}, j, s) =
   \mathcal{F}(\mathbf{z} - s\mathbf{e}_j, \tau \cup \{j\}, j, s)$, whose associated tile is
   $\mathcal{T}(\mathbf{z} - s\mathbf{e}_j, \tau \cup \{j\}) =
   \Pi(S_{\tau \cup \{j\}}(M)) + M(\mathbf{z} - s\mathbf{e}_j)$. Definition 5.11 (`main.tex:1053`)
   writes the correct translation $\mathbf{q} = \mathbf{p} - M(\mathbf{z} - s\mathbf{e}_j)$ for
   $F \in \mathbf{F}(\mathbf{z}, \tau)$, whereas the prose immediately following Definition 5.12
   (`main.tex:1070`) and the proof of Lemma 5.20 (`main.tex:1279`) write $\mathbf{z} + s\mathbf{e}_j$.
2. Lemma 5.13 (`main.tex:1080-1085`) assumes only that the segment
   $[\mathbf{p}, \mathbf{p} + \varepsilon \mathbf{w}]$ meets the union of all facets at a single
   interior point $\mathbf{q}$, without excluding points $\mathbf{q}$ that lie on the relative
   boundary (`intrinsicFrontier`) of some facet, and asserts
   $f(\mathbf{p} + \varepsilon \mathbf{w}) - f(\mathbf{p}) = \sum_{F \ni \mathbf{q}} \mathrm{wsgn}(F)\mathrm{tsgn}(F)$.

**Issues**:
1. For $F = \widetilde{\mathcal{F}}(\mathbf{z}, \sigma, j, s) = \mathcal{F}(\mathbf{z} \mp s\mathbf{e}_j, \sigma, j, s)$,
   the tile translation offset is $\mathbf{z} - s\mathbf{e}_j$ when $j \in \sigma$ (the
   $\mathbf{F}(\mathbf{z}, \tau)$ case, as in Definition 5.11) and $\mathbf{z} + s\mathbf{e}_j$ when
   $j \notin \sigma$ (the $\overline{\mathbf{F}}(\mathbf{z}, \gamma)$ dual). Writing
   $\mathbf{z} + s\mathbf{e}_j$ for $F \in \mathbf{F}(\mathbf{z}, \tau)$ at `main.tex:1070` and
   `main.tex:1279` reverses the shift when $s = 1$.
2. If $\mathbf{q}$ lies on the relative boundary of facets, a segment $[\mathbf{p}, \mathbf{p} + \varepsilon\mathbf{w}]$
   can graze lower-dimensional faces of tiles or cross a ridge shared by multiple adjacent facets,
   causing $\sum_{F \ni \mathbf{q}} \mathrm{wsgn}(F)\mathrm{tsgn}(F)$ to disagree with
   $f(\mathbf{p} + \varepsilon\mathbf{w}) - f(\mathbf{p})$.

**Formalized counterexample**:
- `Papers.arxiv_2307_07900.counterexample_lem_contrib_intrinsicFrontier` (`Errata.lean`):
  for $r = 2, k = 1$, invertible $3 \times 3$ matrix
  $M = \begin{bmatrix} 1 & 0 & 2 \\ 0 & 1 & 1 \\ -1 & -1 & -1 \end{bmatrix}$ ($\det M = 2$, with
  all three fragment determinants $1, -1, -2$ nonzero), generic $\mathbf{w} = (1, 1, 1)^\top$,
  $\mathbf{p} = (-1/20, -1/20, 9/20)^\top$, and $\varepsilon = 1/10$, the segment
  $[\mathbf{p}, \mathbf{p} + \varepsilon\mathbf{w}]$ meets the union of all facets at the unique
  interior point $\mathbf{q} = (0, 0, 1/2)^\top$ (lying on the relative boundaries of 6 facets
  across three distinct tiles with $\sigma \in \{\{1, 2\}, \{1, 3\}, \{2, 3\}\}$), yet
  $f(\mathbf{p} + \varepsilon\mathbf{w}) - f(\mathbf{p}) = 0$ while
  $\sum_{F \ni \mathbf{q}} \mathrm{wsgn}(F)\mathrm{tsgn}(F) = 2 \neq 0$.

**Repair**: Keep $\mathbf{q} = \mathbf{p} - M(\mathbf{z} - s\mathbf{e}_j)$ for $j \in \sigma$ (and
$\mathbf{p} - M(\mathbf{z} + s\mathbf{e}_j)$ for $j \notin \sigma$, i.e. uniformly
$\mathbf{p} - M\mathbf{f}_z$ in `wsgn`, `CrossingSigns.lean`), and add the hypothesis that the
segment avoids the relative boundary (`intrinsicFrontier`) of every facet in Lemma 5.13
(`signedTileCount_add_smul_sub_eq_sum_wsgn_mul_tsgn` in `CrossingSigns.lean`). Note that
Theorem 5.29 already imposes this exact boundary-avoidance hypothesis.

---

### 3. Section 5.5: Theorem 5.25 (`main.tex:1417-1420`), Corollary 5.26 (`main.tex:1425-1427`), and Example 5.28 (`main.tex:1443-1459`)

**Source statements**:
1. Theorem 5.25 and Corollary 5.26 are stated for arbitrary $\tau \in \binom{[r+k]}{r-1}$ and
   $\mathbf{z} \in \mathbb{Z}^{r+k}$ without assuming that the fragment matrices
   $S_{\tau \cup \{j\}}(M)$ ($j \notin \tau$) are nonsingular.
2. In Example 5.28 and Figure 3 (`main.tex:1362-1412`),
   for the running $4 \times 4$ matrix $M$, $\mathbf{w} = (1, 1, 1, 1)^\top$, and $\tau = \{2\}$,
   the paper lists $\widetilde{\mathcal{F}}(\mathbf{0}, \{2, 4\}, 4, 1) \in \mathbf{F}^\uparrow(\mathbf{0}, \{2\})$
   and $\widetilde{\mathcal{F}}(\mathbf{0}, \{2, 4\}, 4, 0) \in \mathbf{F}^\downarrow(\mathbf{0}, \{2\})$.

**Issues**:
1. *Singular fragments in Theorem 5.25 / Corollary 5.26*: When a fragment $S_{\tau \cup \{j\}}(M)$
   is singular, the corresponding facet is empty while the kernel vector $\mathbf{h}$ of
   $\overline{C}_{\widehat{\tau}}(M)$ can have zero or sign-degenerate coordinates, breaking both
   the zonotope union equality in Theorem 5.25 and the two-facet pairing in Corollary 5.26.
   (By contrast, Theorem 5.29 and Theorem 3.7 still hold unconditionally for all invertible $M$,
   via Vandermonde perturbation in `MainTheorem.lean`.)
2. *Sign slip in Example 5.28 and Figure 3*: For $M$, the negated bottom block restricted to
   $\widehat{\{2\}} = \{1, 3, 4\}$ is
   $\overline{C}_{\{1, 3, 4\}}(M) = \begin{bmatrix} -2 & 1 & -1 \\ 0 & 2 & -3 \end{bmatrix}$
   (`main.tex:1457`). The kernel vector $\mathbf{h}$ from Proposition 5.24 (`main.tex:1335`,
   proportional to the Cramer vector of Lemma 5.16) is
   $(2, 12, 8)^\top$ (all three entries strictly positive), so the $s = 0$ facets for all
   $j \in \{1, 3, 4\}$ belong to $\mathbf{F}^\uparrow(\mathbf{0}, \{2\})$ and all $s = 1$ facets
   belong to $\mathbf{F}^\downarrow(\mathbf{0}, \{2\})$. Figure 3 (`main.tex:1369, 1392`) plots
   $\overline{\mathbf{c}}_4$ as $(-1, 3)$ rather than $(-1, -3)$, flipping the $j = 4$ facet.

**Formalized counterexamples / verifications**:
- `Papers.arxiv_2307_07900.counterexample_thm_sameproj_and_doubleIntersection_singular_fragment`
  (`Errata.lean`): $r = k = 1$, invertible $2 \times 2$ matrix
  $M = \begin{bmatrix} 1 & 0 \\ 1 & 1 \end{bmatrix}$ with generic $\mathbf{w} = (1, 2)^\top$, where
  fragment $S_{\{2\}}(M)$ is singular, neither $\mathbf{F}^\uparrow(\mathbf{0}, \emptyset)$ nor
  $\mathbf{F}^\downarrow(\mathbf{0}, \emptyset)$ covers $Z(\overline{C}_{\{1, 2\}}(M))$, and the
  boundary-avoiding point $\mathbf{p} = (0, -1/2)^\top$ belongs to $\mathbf{F}^\downarrow(\mathbf{0}, \emptyset)$
  with no partner in $\mathbf{F}^\uparrow(\mathbf{0}, \emptyset)$.
- `Papers.arxiv_2307_07900.tauKernelVec_exampleMatrix_one`,
  `facetGroupTauUp_exampleMatrix_one`, and `facetGroupTauDown_exampleMatrix_one` (`Examples.lean`):
  explicit computation showing `tauKernelVec = ![2, 12, 8]` and the corrected $s = 0$ / $s = 1$
  partition for $\tau = \{2\}$.

**Repair**: Assume every fragment $S_{\tau \cup \{j\}}(M)$ ($j \notin \tau$) is nonsingular in
Theorem 5.25 and Corollary 5.26 (`sameproj_facetGroupTau`, `doubleIntersection_facetGroupTau`, and
their $\gamma$-counterparts in `FacetPairing.lean`), and recover the unconditional main theorems
(`signedTileCount_eq`, `signedTileCount_constant`, `signedTileCount_add_smul_eq`) for all
invertible $M$ by perturbation (`MainTheorem.lean`). In Example 5.28, swap $s = 0$ and $s = 1$ on
the $j = 4$ facet.

---

### 4. Section 7: Proposition 7.3 (`main.tex:1566-1570`, unlabeled)

**Source statement**: Assuming all entries of $\overline{C}_{[r+k]}(M)$ are integers and the GCD of
its maximal minors is $1$, there exists an $r \times r$ matrix $B$ such that for each
$\sigma \in \binom{[r+k]}{r}$ there are $\det(\overline{C}_{\widehat{\sigma}}(M))$ integer vectors
$\mathbf{x}_1, \dots, \mathbf{x}_{\det(\overline{C}_{\widehat{\sigma}}(M))} \in \mathbb{Z}^r$
satisfying
$$
\biguplus_{\mathbf{z} \in \mathbb{Z}^{r+k}} \mathrm{rRestrict}(\mathcal{T}(\mathbf{z}, \sigma))
= \biguplus_{i \in [\det(\overline{C}_{\widehat{\sigma}}(M))]}
  \left(\biguplus_{\mathbf{z} \in \mathbb{Z}^r} \Pi(C_\sigma(M)) + \mathbf{x}_i + B\mathbf{z}\right).
$$

**Issues**:
1. *Unsigned count $|\det(\overline{C}_{\widehat{\sigma}}(M))|$*: The determinant
   $\det(\overline{C}_{\widehat{\sigma}}(M))$ can be negative (even in the paper's own Figure 4 /
   `main.tex:1548`, where $\det(\overline{C}_{\{3, 4\}}(M)) = -1$ and $\det(\overline{C}_{\{1, 3\}}(M)) = -4$);
   as the proof sketch on line 1573 notes, the multiplicity is $|\det(\overline{C}_{\widehat{\sigma}}(M))|$.
2. *Empty slices on the left-hand side*: Only lattice points $\mathbf{z} \in \mathbb{Z}^{r+k}$ with
   $\overline{C}_{[r+k]}(M)\mathbf{z} \in \Pi(\overline{C}_{\widehat{\sigma}}(M))$ produce nonempty
   slices $\mathrm{rRestrict}(\mathcal{T}(\mathbf{z}, \sigma))$; for all other $\mathbf{z}$ the
   slice is $\emptyset$ (so the equality holds as a multiset of nonempty slices or pointwise sum of
   indicator functions).
3. *Real vs. integer shifts $\mathbf{x}_i$*: The hypothesis only requires integrality of the bottom
   $k$ rows $\overline{C}_{[r+k]}(M)$, not the top $r$ rows $C_{[r+k]}(M)$. When $C_{[r+k]}(M)$ has
   non-integer entries, the translation offsets $\mathbf{x}_i$ lie in $\mathbb{R}^r$ rather than
   $\mathbb{Z}^r$ (and $B$ is a real matrix, not an integer matrix); integer shifts
   $\mathbf{x}_i \in \mathbb{Z}^r$ and an integer matrix $B$ hold when $C_{[r+k]}(M)$ is also
   integral.

**Formalized counterexamples**:
- `Papers.arxiv_2307_07900.exists_neg_det_botSubmatrix_complFragment` (`Errata.lean`):
  $r = k = 1$, $M = I_2$, generic $\mathbf{w} = (1, -1)^\top$, $L = \begin{bmatrix} 0 & -1 \end{bmatrix}$
  with `L.minorGcd = 1`, where $\det(\overline{C}_{\widehat{\{1\}}}(M)) = -1 < 0$.
- `Papers.arxiv_2307_07900.counterexample_slice_periodicity_int_shift` (`Errata.lean`):
  $r = k = 1$, invertible $2 \times 2$ matrix $M = \begin{bmatrix} \sqrt{2} & 1 \\ -1 & 0 \end{bmatrix}$
  with integral $\overline{C}_{[2]}(M) = \begin{bmatrix} 1 & 0 \end{bmatrix}$ of maximal-minor
  GCD `1`, generic $\mathbf{w} = (1, -1)^\top$, and non-integer top block, where no real
  $1 \times 1$ matrix $B \in \mathbb{R}^{1 \times 1}$ and integer shift $\mathbf{x}_1 \in \mathbb{Z}^1$
  can generate the family of nonempty slices of $\mathcal{T}(\mathbf{z}, \{2\})$.

**Repair**: Replace $\det(\overline{C}_{\widehat{\sigma}}(M))$ by $|\det(\overline{C}_{\widehat{\sigma}}(M))|$,
index the bijection over nonempty slices $\overline{C}_{[r+k]}(M)\mathbf{z} \in \Pi(\overline{C}_{\widehat{\sigma}}(M))$
(or state the equality on slice indicator sums), allow real shifts $\mathbf{x}_i \in \mathbb{R}^r$
and real $B$ when only $\overline{C}_{[r+k]}(M)$ is integral (`exists_slice_periodic_decomposition`
in `SlicePeriodicity.lean`), and obtain integer $B$ and integer shifts $\mathbf{x}_i \in \mathbb{Z}^r$
under the additional assumption that $C_{[r+k]}(M)$ is integral
(`exists_slice_periodic_decomposition_int` in `SlicePeriodicity.lean`).

---

### 5. Minor Sign Slips in Concrete Examples (Section 1 `main.tex:246-247` and Example 3.9 `main.tex:731, 736-737`)

1. *Section 1 (`main.tex:246-247`)*: For $K = \begin{bmatrix} 1 & 2 \\ -1 & 3 \end{bmatrix}$ and
   $L = \begin{bmatrix} 1 & 2 \\ 1 & 5 \end{bmatrix}$, the prose states that $\det S_{\{1\}}(K)$
   and $\det S_{\{2\}}(K)$ are "both positive" and that $\det S_{\{1\}}(L) > 0 > \det S_{\{2\}}(L)$.
   Direct evaluation gives $\det S_{\{1\}}(K) = -3 < 0$ and $\det S_{\{2\}}(K) = -2 < 0$ (summing
   to $-\det K = -5$), and $\det S_{\{1\}}(L) = -5 < 0 < 2 = \det S_{\{2\}}(L)$
   (`det_fragmentMatrix_introMatrix_zero`, `det_fragmentMatrix_introMatrix_one`,
   `det_fragmentMatrix_introSignedMatrix_zero`, `det_fragmentMatrix_introSignedMatrix_one` in
   `Examples.lean`).
2. *Example 3.9 (`main.tex:731, 736-737`)*: The displayed entries
   $(S_{\{2,3\}}(M)^{-1}\mathbf{w})_2 = \frac{1}{2}w_1 + w_2$ and
   $(S_{\{3,4\}}(M)^{-1}\mathbf{w})_4 = \frac{1}{5}w_1 + \frac{2}{5}w_2$ (`main.tex:730`) are both
   positive when $w_1 > -2 w_2$ and both negative when $w_1 < -2 w_2$, rather than $w_1 \gtrless 2 w_2$
   (`generic_exampleMatrix_boundary_dichotomy` in `Examples.lean`).

## Source & Attribution

- **Title**: *Fragmenting any Parallelepiped into a Signed Tiling*
- **Author(s)**: Joseph Doolittle, Alex McDonough
- **Copyright**: Copyright © 2023–2024 Joseph Doolittle, Alex McDonough (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.07900 (`arXiv:2307.07900v2`, 2023); published in *Discrete & Computational Geometry* (2024), DOI: https://doi.org/10.1007/s00454-024-00664-8
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of every compiled definition,
lemma, proposition, theorem, corollary, and concrete example in *Fragmenting any Parallelepiped into
a Signed Tiling* (`arXiv:2307.07900`), proved entirely under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with no external axioms or unproven hypotheses. All declarations
reside in `namespace Papers.arxiv_2307_07900` and are re-exported from
`Papers/arxiv_2307_07900/`.

### Main Formalized Results

- **Main Theorem (Theorem 3.7)**: `signedTileCount_eq` proves unconditionally for all
  `r, k : ℕ`, every invertible real `(r + k) × (r + k)` matrix `M`, every generic direction
  `w : Fin (r + k) → ℝ`, and every point `p : Fin (r + k) → ℝ` that
  `signedTileCount M w p = (-1 : ℤ) ^ k * realSign M.det`.
- **Constancy & Direction Independence (Lemma 6.2)**: `signedTileCount_constant` and
  `signedTileCount_indep_of_direction`.
- **Traditional Tiling Corollary (Corollary 3.10)**:
  `traditional_tiling_of_det_fragmentMatrix_nonneg` and
  `traditional_tiling_of_det_fragmentMatrix_nonpos` show that when all fragment determinants
  $\det(S_\sigma(M))$ share the same sign (weakly), the tiles $\mathcal{T}(\mathbf{z}, \sigma)$
  partition $\mathbb{R}^{r+k}$ into pairwise disjoint sets.
- **Lower-Dimensional Slice Corollary (Corollary 7.2)**: `signedTileCountSlice_eq`
  shows that restricting the tiles to $\mathbb{R}^r \times \{0\}^k$ preserves the constant signed
  tile count $(-1)^k \mathrm{sgn}(\det(M))$.
- **Slice Periodicity Proposition (Proposition 7.3)**: `exists_slice_periodic_decomposition` (real shifts
  when $\overline{C}_{[r+k]}(M)$ is integral with maximal-minor GCD `1`) and
  `exists_slice_periodic_decomposition_int` (integer shifts when the full matrix $M$ is integral).
- **Average Weight, Facet Structure, Zonotope Double Cover, and Path Constancy**: complete
  formalizations of Sections 2–6 (Lemmas 2.2, 2.3, 2.5, 4.1, 4.2, Theorem 4.3, Corollary 4.4,
  Lemmas 5.4, 5.5, 5.6, Proposition 5.8, Corollary 5.9, Proposition 5.10, Lemmas 5.13, 5.15, 5.16,
  Proposition 5.17, Lemmas 5.19, 5.20, Corollaries 5.21, 5.22, Lemma 5.23, Proposition 5.24,
  Theorem 5.25, Corollary 5.26, Theorem 5.29, and Lemma 6.1).
- **Concrete Examples (`Examples.lean`)**: full formalizations of the Section 1 2D matrices,
  Example 3.3, Example 3.9 — including the global `(1, 0) / (2, 1) / (3, 2)` tile multiplicity
  classification (`exampleMatrix_tile_multiplicity`, `exampleMatrix_tsum_multiplicity`) and exact
  positive/negative tile sets and counts for `examplePoint` (`negTile_set_examplePoint_of_pos`/`_neg`,
  `posTile_set_examplePoint_of_pos`/`_neg`, `examplePoint_tile_counts_dichotomy`) — Example 5.28,
  and Example 7.5.

Several intermediate propositions in Sections 5 and 7 require minor side conditions (such as
nondegeneracy of fragment determinants, relative-boundary avoidance in Lemma 5.13, or
integrality of the top block for integer shifts in Section 7) that do not affect the unconditional
headline theorems (Theorem 3.7, Lemma 6.2, Theorem 5.29, Corollary 3.10, Corollary 7.2). Each
qualification is documented in `## Formalization Notes` together with a compiling counterexample
witness in `Errata.lean`.

## Module Map

| Module | Source Sections | Key Formalized Results |
|:--- |:--- |:--- |
| `Papers/arxiv_2307_07900/` | Umbrella | Re-exports all 12 modules below. |
| `Papers/arxiv_2307_07900/Defs.lean` | §§2, 3.1–3.2 | Half-open parallelepipeds/zonotopes, `IsGenericDirection`, Lemmas 2.2, 2.3, 2.5, `fragmentMatrix`, `tile`, `signedTileCount`, `exists_isGenericDirection`. |
| `Papers/arxiv_2307_07900/AverageWeight.lean` | §4 | Lemmas 4.1, 4.2, Theorem 4.3, Corollary 4.4. |
| `Papers/arxiv_2307_07900/Facets.lean` | §§5.1–5.2 | `FacetIndex`, `facetSet`, `tildeFacet`, Lemmas 5.4, 5.5, 5.6, Proposition 5.8, Corollary 5.9, Proposition 5.10. |
| `Papers/arxiv_2307_07900/ZonotopeCover.lean` | §5.4 | Lemmas 5.15, 5.16, `cramerKernelVec`, Proposition 5.17. |
| `Papers/arxiv_2307_07900/CrossingSigns.lean` | §5.3 | `wsgn`, `tsgn`, `facetGroupTauUp`/`Down`, `facetGroupGammaUp`/`Down`, Lemma 5.13. |
| `Papers/arxiv_2307_07900/UpDownProjections.lean` | §5.5 (part 1) | `lambdaVec`, Lemmas 5.19, 5.20, `tauKernelVec`, `gammaKernelVec`, Corollaries 5.21, 5.22. |
| `Papers/arxiv_2307_07900/FacetPairing.lean` | §5.5 (part 2) | Lemma 5.23, Proposition 5.24, Theorem 5.25, Corollary 5.26, Theorem 5.29 (nondegenerate fragments). |
| `Papers/arxiv_2307_07900/SlicePeriodicity.lean` | §7 | `sliceFirst`, `exists_unimodular_split_of_minorGcd_eq_one` (via `Matrix.minorGcd`), `exists_slice_periodic_decomposition`, `exists_slice_periodic_decomposition_int` (Proposition 7.3). |
| `Papers/arxiv_2307_07900/PathConstancy.lean` | §6 | Lemma 6.1, `exists_ball_signedTileCount_eq`, `signedTileCount_constant_of_forall_isUnit_det`, `signedTileCount_eq_of_forall_isUnit_det`. |
| `Papers/arxiv_2307_07900/MainTheorem.lean` | §§3.2, 5.5, 6, 7 | Vandermonde perturbation, unconditional `signedTileCount_eq` (Theorem 3.7), `signedTileCount_constant` (Lemma 6.2), `signedTileCount_add_smul_eq` (Theorem 5.29), Corollary 3.10, Corollary 7.2. |
| `Papers/arxiv_2307_07900/Examples.lean` | §§1, 3, 5.5, 7 | 2D motivating matrices, running 4D example (Example 3.3, Example 3.9 incl. global `(1,0)/(2,1)/(3,2)` multiplicity and exact `examplePoint` tile sets/counts, Example 5.28, Example 7.5), and joint instantiations of Theorem 3.7, Corollary 3.10, Corollary 7.2, and Proposition 7.3. |
| `Papers/arxiv_2307_07900/Errata.lean` | §§5, 7 | Explicit standing-assumption counterexample witnesses for the qualifications in `## Formalization Notes`. |
