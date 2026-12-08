# Formalization of `arXiv:2305.18587v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Gröbner basis and Krull dimension of Lovász-Saks-Sherijver ideal
associated to a tree* by Mohammad Farrokhi Derakhshandeh Ghouchan and Ali Akbar Yazdan Pour.

## Formalization Notes

This file records statements in *Gröbner basis and Krull dimension of Lovász-Saks-Sherijver
ideal associated to a tree* by Mohammad Farrokhi Derakhshandeh Ghouchan and Ali Akbar Yazdan Pour
(`arXiv:2305.18587v1`, `main.tex`) that require a mathematical
correction under the paper's standing assumptions, together with compiling Lean 4 counterexamples
in `Papers/arxiv_2305_18587/ErrataWitnesses.lean` and the amended statements proved in the main
formalization.

### 1. Theorem 2.1(i): Odd-Path Factor $z_P$ Omits Even-Position Interior Variables

- **Source location**: `arXiv:2305.18587v1`, Section 2, Theorem 2.1(i), `main.tex:160–162`.
- **Published statement**: For a path $P : v_1, v_2, \ldots, v_{2m}$ of odd length in a tree $T$,
  the paper defines $g_P := (x_{v_1} x_{v_{2m}} + y_{v_1} y_{v_{2m}}) z_P$ with
  $z_P = y_{v_3} \cdots y_{v_{2m-1}}$ (omitting $y_{v_2}, y_{v_4}, \ldots, y_{v_{2m-2}}$).
- **Counterexample**: On the 4-vertex path $P_4 : 0 - 1 - 2 - 3$ (1-based $v_1, v_2, v_3, v_4$) over
  $\mathbb{Q}$, omitting $y_{v_2}$ gives $(x_0 x_3 + y_0 y_3) y_2 \notin L_{P_4}^{\mathbb{Q}}(2)$,
  witnessed by the evaluation $(x_0, y_0) = (1, 1)$, $(x_1, y_1) = (0, 0)$, $(x_2, y_2) = (0, 1)$,
  $(x_3, y_3) = (1, 0)$, which vanishes on all edge generators of $L_{P_4}^{\mathbb{Q}}(2)$ and
  evaluates $(x_0 x_3 + y_0 y_3) y_2$ to $1$. Verified in Lean by
  `Papers.arxiv_2305_18587.pathFour_origZ_notMem_lssTwoIdeal`.
- **Formalization**: Define $z_P := \prod_{k=2}^{2m-1} y_{v_k}$ (the product over all interior vertices of
  $P$), matching the telescopic proof in `main.tex:177–182`. Verified in Lean by
  `gOddPath`, `gOddPath_mem_lssTwoIdeal`, `pathFour_gOddPath_mem_lssTwoIdeal`, and
  `groebnerBasis_treeGroebnerSet`.

### 2. Section 2, Example (i): Star Graph Center Label $2$ vs. $1$

- **Source location**: `arXiv:2305.18587v1`, Section 2, Example (i), `main.tex:417–419`.
- **Published statement**: For the star graph $S_n$ of order $n$ with central vertex labeled $2$
  (in 1-based indexing), the paper states that
  $\mathcal{G} := \{x_1 x_i + y_1 y_i : 2 \le i \le n\} \cup \{x_i y_1 y_j - x_j y_1 y_i : 2 \le i < j \le n\}$
  is a reduced Gröbner basis of $L_{S_n}^{\mathbb{K}}(2)$.
- **Counterexample**: For $n = 3$ with central vertex labeled $1$ in 0-based indexing ($2$ in 1-based
  indexing), the labeling is ascending (`starThree_centerOne_isAscendingLabeling`), but $0$ and $2$
  are non-adjacent leaves and the literal generator $x_0 x_2 + y_0 y_2$ does not lie in
  $L_{S_3}^{\mathbb{Q}}(2)$ (witnessed by $(x_0, y_0) = (1, 1)$, $(x_1, y_1) = (0, 0)$,
  $(x_2, y_2) = (1, 0)$). Verified in Lean by
  `Papers.arxiv_2305_18587.starThree_centerOne_gen_notMem_lssTwoIdeal`.
- **Formalization**: Label the central vertex of $S_n$ by $1$ in 1-based indexing (`0 : Fin n` in 0-based
  indexing). With center label $1$, $\mathcal{G}$ is indeed a reduced Gröbner basis of
  $L_{S_n}^{\mathbb{K}}(2)$, verified in `isReducedGroebnerBasis_starGraph_zero`.

### 3. Corollary 3.3: Dimension Bounds Require $n \ge 2$

- **Source location**: `arXiv:2305.18587v1`, Section 3, Corollary 3.3, `main.tex:586–590`.
- **Published statement**: For any tree $T$ on $[n]$,
  $n + 1 \le \dim(S / L_T^{\mathbb{K}}(2)) \le p(T) + n - 1$, where $p(T)$ is the number of
  pendant (degree-$1$) vertices of $T$.
- **Counterexample**: For the 1-vertex tree $P_1$ ($n = 1$), $L_{P_1}^{\mathbb{Q}}(2) = (0)$ in
  $\mathbb{Q}[x_0, y_0]$, so $\dim(\mathbb{Q}[x_0, y_0] / L_{P_1}^{\mathbb{Q}}(2)) = 2$, whereas
  $p(P_1) = 0$ and $p(P_1) + n - 1 = 0 < 2$. Verified in Lean by
  `Papers.arxiv_2305_18587.pathOne_ringKrullDim_and_pendants`.
- **Formalization**: Add the hypothesis $n \ge 2$ (for which $p(T) \ge 2$). Both inequalities are verified
  for all finite trees with at least $2$ vertices in `ringKrullDim_lssTwoIdeal_bounds` (the lower
  bound $n + 1 \le \dim(S / L_T^{\mathbb{K}}(2))$ holds for all $n \ge 1$).

### 4. Section 3, Remark 2: Off-by-One Exponent $d = \dim \Delta(T, \ell)$

- **Source location**: `arXiv:2305.18587v1`, Section 3, Remark 2, `main.tex:626–632`.
- **Published statement**: Setting $d := \dim \Delta(T, \ell)$ and
  $\Delta_i(T, \ell) := \{(A, A') \in \Delta(T, \ell) : |A| + |A'| = i\}$, the paper writes
  $\mathrm{Hilb}(S / L_T^{\mathbb{K}}(2), t) = \frac{1}{(1 - t)^d} \sum_{i=0}^d |\Delta_i(T, \ell)| t^i (1 - t)^{d - i}$.
- **Counterexample**: Since $\dim(S / L_T^{\mathbb{K}}(2)) = \dim \Delta(T, \ell) + 1$ (Proposition
  3.2), the largest face cardinality is $\dim \Delta(T, \ell) + 1$, not $\dim \Delta(T, \ell)$. On
  $P_2$, $\max_{(A, A') \in \Delta(P_2, \ell)} (|A| + |A'|) = 3$, so $\dim \Delta(P_2, \ell) = 2$,
  and $\mathrm{Hilb}(\mathbb{Q}[x, y] / L_{P_2}^{\mathbb{Q}}(2), t) \cdot (1 - t)^2$ has $t^3$
  coefficient $2 \ne 0$, disagreeing with the degree-$\le 2$ polynomial on the right-hand side.
  Verified in Lean by `dim_treeInitialComplex_pathTwo` and
  `pathTwo_hilbertSeries_mul_sq_ne_remark2`.
- **Formalization**: Replace $d = \dim \Delta(T, \ell)$ by
  $D := \dim \Delta(T, \ell) + 1 = \max_{(A, A') \in \Delta(T, \ell)} (|A| + |A'|) = \dim(S / L_T^{\mathbb{K}}(2))$.
  Verified in Lean by `hilbertSeries_lssTwoIdeal_mul_one_sub_X_pow` and
  `faceCount_treeInitialComplex_indep_labeling`.

### 5. Section 3, Peeling Definition, Proposition 3.4, and Remark 3: Unconditional Removal of Pendant-Path Neighbors

- **Source location**: `arXiv:2305.18587v1`, Section 3, peeling definition (`main.tex:691`),
  Proposition 3.4 (`main.tex:778–781`, proof `main.tex:852–855`), and Remark 3
  (`main.tex:875–878`).
- **Published statement**: In `main.tex:691`, at each stage $i \ge 1$ the paper sets
  $\mathscr{P}_i^*(T)$ to all maximal pendant paths of $T_i$,
  $\mathscr{P}_i(T) := V(\bigcup \mathscr{P}_i^*(T))$, and
  $\mathscr{Q}_i(T) := N_{T_i}(\mathscr{P}_i(T)) \setminus \mathscr{P}_i(T)$, removing all of
  $\mathscr{P}_i(T) \cup \mathscr{Q}_i(T)$ before stage $i + 1$. The proof of Proposition 3.4 then
  uses $\deg_{T[\mathscr{P}_i(T) \cup \mathscr{P}_{i+1}(T) \cup \{q\}]}(q) \ge 3$ for every
  $q \in \mathscr{Q}_i(T)$ (`main.tex:854`).
- **Counterexample**: Consider the 8-vertex tree $T$ with edges
  $0-1, 0-2, 0-3, 2-4, 2-5, 3-6, 3-7$ (`eightVertTree`, verified to be a tree by
  `eightVertTree_isTree`). At stage $1$, the maximal pendant paths are $\{1\}, \{4\}, \{5\}, \{6\}, \{7\}$
  ($5$ paths, $5$ vertices), and their neighborhood is $\{0, 2, 3\}$. Thus unconditional removal
  terminates after stage $1$ with $T_2 = \varnothing$, giving $|\mathscr{P}(T)| + |\mathscr{P}^*(T)| = 5 + 5 = 10$
  and placing vertex $0 \in \mathscr{Q}_1(T)$ even though $0$ has only $1$ neighbor in
  $\mathscr{P}_1(T)$ (violating eq. (6) of `main.tex:854`). However, taking
  $V = \{0, 1, 4, 5, 6, 7\}$ gives $d(V) = |V| + c(T[V]) = 6 + 5 = 11$, and
  $\dim(S / L_T^{\mathbb{K}}(2)) = \max_V d(V) = 11 > 10$. Verified in Lean by
  `Papers.arxiv_2305_18587.eightVertTree_literal_peeling_fails`.
- **Formalization**: At each stage $i \ge 1$ on $H_i$, let $\mathscr{P}_{\mathrm{all}}(H_i)$ be the
  maximal pendant paths of $T[H_i]$ and define
  $\mathscr{Q}_i(T) := \{q \in H_i \setminus V(\mathscr{P}_{\mathrm{all}}(H_i)) : |N_{T[H_i]}(q) \cap V(\mathscr{P}_{\mathrm{all}}(H_i))| \ge 2\}$
  (attachment vertices with at least $2$ neighbors in maximal pendant paths of $T[H_i]$). Peel
  only the maximal pendant paths whose attachment vertex lies in $\mathscr{Q}_i(T)$ (along with
  whole components of $T[H_i]$ that are paths), deferring pendant paths attached to vertices with
  only $1$ pendant-path neighbor to later stages. With this definition (`repairedAttachStep`,
  `repairedPendantPathsStep`, `pendantDecompPaths`, `pendantDecompVerts`), the decomposition agrees
  with all examples in the paper (paths, stars $S_n$ for $n \ge 4$, and Figure 1) and yields exact
  equality $\dim(S / L_T^{\mathbb{K}}(2)) = |\mathscr{P}(T)| + |\mathscr{P}^*(T)|$ for every finite
  tree $T$, verified in `ringKrullDim_lssTwoIdeal_eq_card_pendantDecomp`,
  `ringKrullDim_lssIdeal_two_eq_card_pendantDecomp`, and `remark_3_witness`.

## Source & Attribution

- **Title**: *Gröbner basis and Krull dimension of Lovász-Saks-Sherijver ideal associated to a tree*
- **Author(s)**: Mohammad Farrokhi Derakhshandeh Ghouchan, Ali Akbar Yazdan Pour
- **Copyright**: Copyright © 2023 Mohammad Farrokhi Derakhshandeh Ghouchan, Ali Akbar Yazdan Pour (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.18587 (`arXiv:2305.18587v1`); arXiv math.AC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` ([Formalization Notes](#formalization-notes)) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every compiled definition, lemma, proposition, theorem, corollary, remark, and example in
  `main.tex` (`arXiv:2305.18587v1`)—including Theorem 1.1 (`buchbergerCriterion`, recalled 1-to-1
  from `TauCeti.RingTheory.MvPolynomial.Groebner.Buchberger`) and all new results of Sections
  2–3—is formalized inside `namespace Papers.arxiv_2305_18587` and exported by
  `Papers/arxiv_2305_18587/` (with the underlying Section 1 definition of a Gröbner basis
  supplied by `TauCeti`'s `MonomialOrder.IsGroebnerBasis`).
- Five formalization notes in `arXiv:2305.18587v1` (Theorem 2.1(i) odd-path factor $z_P$,
  Section 2 Example (i) star center label, Corollary 3.3 at $n = 1$, Section 3 Remark 2
  off-by-one exponent $d$, and the Section 3 peeling definition for Proposition 3.4 / Remark 3)
  are documented in `## Formalization Notes`, with compiling counterexamples in
  `Papers/arxiv_2305_18587/ErrataWitnesses.lean` and the amended theorems proved in the main
  modules.

## Module Map

| Module | Paper Coverage | Main Declarations |
| --- | --- | --- |
| `Papers/arxiv_2305_18587/Defs.lean` | Sec. 1–2 definitions, ascending labelings, characteristic-2 binomial edge ideal bridge | `lssIdeal`, `lssTwoIdeal`, `parityBinomialEdgeIdeal`, `lssTwoRingEquiv`, `lssTwoIdeal_eq_parityBinomialEdgeIdeal_of_charP_two`, `lssOrder`, `gOddPath`, `gEvenPath`, `treeGroebnerSet`, `ascendingTreeGroebnerSet`, `IsAscendingLabeling`, `exists_isAscendingLabeling` |
| `Papers/arxiv_2305_18587/PathMembership.lean` | Sec. 1 orthogonal representations & Sec. 2 inclusion $\mathcal{G} \subseteq L_T^{\mathbb{K}}(2)$ | `IsOrthogonalRep`, `eval_eq_zero_forall_mem_lssIdeal_iff_isOrthogonalRep`, `gOddPath_mem_lssTwoIdeal`, `gEvenPath_mem_lssTwoIdeal`, `ideal_span_treeGroebnerSet_eq_lssTwoIdeal`, `ideal_span_ascendingTreeGroebnerSet_eq_lssTwoIdeal` |
| `Papers/arxiv_2305_18587/PathSplitting.lean` | Sec. 2 S-polynomial standard-representation splitting helpers | Pairwise S-polynomial reduction lemmas for odd- and even-path generators |
| `Papers/arxiv_2305_18587/GroebnerBasis.lean` | Sec. 1, Theorem 1.1 (Buchberger's criterion) & Sec. 2, Theorem 2.1 (Gröbner basis & radicality of $L_T^{\mathbb{K}}(2)$) | `buchbergerCriterion`, `groebnerBasis_treeGroebnerSet`, `groebnerBasis_treeGroebnerSet_of_labeling`, `isSquarefreeMonomialIdeal_initialIdeal_lssTwoIdeal`, `isRadical_lssTwoIdeal`, `isRadical_lssIdeal_two` |
| `Papers/arxiv_2305_18587/AscendingGroebner.lean` | Sec. 2, Corollary 2.2 & Sec. 2 Examples (i)–(ii) | `groebnerBasis_ascendingTreeGroebnerSet`, `groebnerBasis_ascendingTreeGroebnerSet_of_labeling`, `initialIdeal_lssTwoIdeal_eq_ascendingInitialIdeal`, `isReducedGroebnerBasis_starGraph_zero`, `isReducedGroebnerBasis_pathGraph` |
| `Papers/arxiv_2305_18587/InitialComplex.lean` | Sec. 3, Lemma 3.1 & initial simplicial complex $\Delta(T, \ell)$ | `idealColonOrAdd`, `iterXOp`, `iterYOp`, `lemma_3_1`, `ascendingInitialIdeal`, `lssSimplicialComplex`, `treeInitialComplex`, `lssSimplicialComplex_eq_treeInitialComplex` |
| `Papers/arxiv_2305_18587/HilbertSeries.lean` | Sec. 3, Eqs. (1)–(2), Remark 1, Proposition 3.2 & Remark 2 | `hilbertSeries_quotient_eq_colon_add_sup`, `hilbertSeries_quotient_sup_regular`, `hilbertSeries_lssTwoIdeal_eq_stanleyReisner`, `hilbertSeries_lssTwoIdeal`, `hilbertSeries_lssTwoIdeal_indep_field`, `ringKrullDim_lssTwoIdeal_eq_sup_card`, `hilbertSeries_lssTwoIdeal_mul_one_sub_X_pow`, `faceCount_treeInitialComplex_indep_labeling` |
| `Papers/arxiv_2305_18587/PendantDecomp.lean` | Sec. 3, iterative pendant-path decomposition & maximization of $d(V) = |V| + c(T[V])$ | `dFunc`, `IsPendantPath`, `repairedAttachStep`, `repairedPendantPathsStep`, `pendantDecompPaths`, `pendantDecompVerts`, `dFunc_pendantDecompVerts`, `dFunc_le_pendantDecomp`, `sup_dFunc_eq_card_pendantDecomp` |
| `Papers/arxiv_2305_18587/PeelingExamples.lean` | Sec. 3, peeling decompositions for $P_n$, $S_n$, and Figure 1 | `pendantDecomp_pathGraph`, `sup_dFunc_pathGraph`, `card_pendantDecomp_starGraph`, `sup_dFunc_starGraph`, `Fig1Vert`, `fig1Tree`, `fig1Tree_isTree`, `pendantDecomp_fig1Tree`, `sup_dFunc_fig1Tree` |
| `Papers/arxiv_2305_18587/KrullDimension.lean` | Sec. 3, Corollary 3.3, Eq. (3), Proposition 3.4, Remark 3 & Final Examples (1)–(3) | `ringKrullDim_lssTwoIdeal_bounds`, `ringKrullDim_lssTwoIdeal_eq_sup_dFunc`, `ringKrullDim_lssTwoIdeal_eq_card_pendantDecomp`, `ringKrullDim_lssIdeal_two_eq_card_pendantDecomp`, `remark_3_witness`, `ringKrullDim_lssTwoIdeal_pathGraph`, `ringKrullDim_lssTwoIdeal_starGraph`, `ringKrullDim_lssTwoIdeal_fig1Tree` |
| `Papers/arxiv_2305_18587/Examples.lean` | Sec. 3, Examples (1)–(2): Hilbert series and $f$-vectors of $P_n$ and $S_n$ | `isWeaklyRegular_pathGraph_lssTwoGens`, `hilbertSeries_lssTwoIdeal_pathGraph_mul_pow`, `faceCount_treeInitialComplex_pathGraph`, `faceCount_treeInitialComplex_starGraph_zero`, `faceCount_treeInitialComplex_starGraph_one`, `faceCount_treeInitialComplex_starGraph_ge_two` |
| `Papers/arxiv_2305_18587/ErrataWitnesses.lean` | Compiling counterexamples for `## Formalization Notes` | `pathFour_origZ_notMem_lssTwoIdeal`, `starThree_centerOne_gen_notMem_lssTwoIdeal`, `pathOne_ringKrullDim_and_pendants`, `pathTwo_hilbertSeries_mul_sq_ne_remark2`, `eightVertTree_literal_peeling_fails` |

## Shared Library Additions

Two reusable commutative-algebra modules were added to `PaperLib/`:

- `PaperLib/RingTheory/Groebner/HomogeneousInitial.lean`: Hilbert-series and Krull-dimension
  preservation between a homogeneous ideal and its initial ideal under a monomial order, plus
  radicality of ideals with squarefree monomial initial ideals.
- `PaperLib/RingTheory/StanleyReisner/HilbertSeries.lean`: Hilbert series of Stanley–Reisner
  rings in terms of face counts and simplicial dimension, and colon/sum Hilbert-series identities.
