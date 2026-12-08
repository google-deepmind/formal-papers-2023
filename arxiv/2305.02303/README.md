# Groups with Finitely Many Busemann Points

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Liran Ron-George and Ariel Yadin
- **Title**: *Groups with finitely many Busemann points*
- **Publication**: *Groups, Geometry, and Dynamics* (2024), DOI `10.4171/ggd/824`
- **arXiv**: `arXiv:2305.02303v1` (`finite_Buseman_boundary-arxiv.tex`)
- **Lean Umbrella**: `Papers.arxiv_2305_02303` (`Papers/arxiv_2305_02303/`)

## Formalization Notes

This note documents one local statement discrepancy encountered while formalizing Liran Ron-George
and Ariel Yadin, *Groups with finitely many Busemann points* (`arXiv:2305.02303v1`,
`finite_Buseman_boundary-arxiv.tex`). This discrepancy is purely
local to an auxiliary lemma and does not affect Lemma 3.1 or Theorem 1.3.

---

### 1. Lemma 3.5 at Word Length $\lvert x \rvert_S = 1$

- **Source location**: Section 3, Lemma 3.5,
  `finite_Buseman_boundary-arxiv.tex`, lines 1212–1273 of `arXiv:2305.02303v1`.
- **Statement in source**: Let $\Gamma(G, S)$ be a Cayley graph (with $S$ a finite symmetric
  generating set of $G$) and let $K \le G$ be a subgroup. Suppose $h : G \to \mathbb{R}$ is a
  $1$-Lipschitz map whose restriction $h|_K$ is a group homomorphism, and $1 \ne x \in K$ satisfies
  $h(x) = \lvert x \rvert_S$. For $U = S \cup \{x, x^{-1}\}$,
  $$\lvert \ker(h|_K) \rvert \le \lvert \partial_b \Gamma(G, U) \rvert.$$
- **Note**: In the proof (`lines 1261–1264`), a shortest $U$-word $u_1 \cdots u_t = g^{-1} x^t$
  with $J = \{j : u_j \in S\}$ satisfies
  $$t \cdot \lvert x \rvert_S \le d_S(\gamma_t, g) \le \sum_{j=1}^t \lvert u_j \rvert_S
    = \lvert J \rvert + (t - \lvert J \rvert) \lvert x \rvert_S
    = t \cdot \lvert x \rvert_S - \lvert J \rvert (\lvert x \rvert_S - 1),$$
  from which the text concludes $\lvert J \rvert = 0$ because $x \ne 1$. However, $x \ne 1$ only
  implies $\lvert x \rvert_S \ge 1$. When $\lvert x \rvert_S = 1$ (equivalently $x \in S \setminus \{1\}$),
  the factor $\lvert x \rvert_S - 1$ vanishes, $U = S \cup \{x, x^{-1}\} = S$, and the inequality
  $\lvert \ker(h|_K) \rvert \le \lvert \partial_b \Gamma(G, U) \rvert$ need not hold.
- **Counterexample on genuine carriers** (`Papers.arxiv_2305_02303.lemma35_counterexample_intProdZMod3` in
  `Papers/arxiv-2305.02303/Lemma35Counterexample.lean`):
  Let $G = \mathbb{Z} \times (\mathbb{Z} / 3\mathbb{Z})$ (`Papers.arxiv_2305_02303.IntProdZMod3`, an infinite
  finitely generated virtually $\mathbb{Z}$ group) with finite symmetric identity-free generating
  set
  $$S = \bigl(\{-1, 0, 1\} \times (\mathbb{Z} / 3\mathbb{Z})\bigr) \setminus \{(0, 0)\}$$
  (`Papers.arxiv_2305_02303.intProdZMod3GenSet`). Take $K = G$, the Busemann point $h(n, c) = n$
  (`Papers.arxiv_2305_02303.intProdZMod3Proj`, whose stabilizer under the group action is all of $G$), and
  $x = (1, 0) \in K \setminus \{1_G\}$. Then $h$ is $1$-Lipschitz on $\Gamma(G, S)$ (since
  $d_S((n_1, c_1), (n_2, c_2)) = \max(\lvert n_1 - n_2 \rvert, 1)$ for distinct elements), $h$ is a
  homomorphism into $\mathbb{Z}$, and $h(x) = 1 = \lvert x \rvert_S$. Yet $U = S \cup \{x, x^{-1}\} = S$,
  $$\ker(h|_K) = \{0\} \times (\mathbb{Z} / 3\mathbb{Z}) \quad\text{has cardinality } 3,$$
  whereas $\partial_b \Gamma(G, U) = \partial \Gamma(G, S) = \{h, -h\}$ has cardinality $2$.
- **Adjusted formulation and unconditional downstream resolution** (`Papers/arxiv-2305.02303/FiniteBusemann.lean`):
  1. Adding the hypothesis $2 \le \lvert x \rvert_S$ (equivalently $x \notin S$ for $x \ne 1$, see
     `Papers.arxiv_2305_02303.two_le_wordLength_iff_notMem`) makes $\lvert x \rvert_S - 1 \ge 1$, so the proof in
     `arXiv:2305.02303v1` goes through verbatim
     (`Papers.arxiv_2305_02303.encard_ker_le_encard_cayleyBusemannBoundary_of_two_le_wordLength`).
  2. For any $1 \ne x \in K$ with $h(x) = \lvert x \rvert_S$, Lemma 3.4 gives
     $\lvert x^2 \rvert_S = 2 \lvert x \rvert_S \ge 2$ and $h(x^2) = 2 h(x) = \lvert x^2 \rvert_S$.
     Applying the amended bound to $x^2 \in K$ yields the unconditional inequality
     $$\lvert \ker(h|_K) \rvert \le \lvert \partial_b \Gamma(G, S \cup \{x^2, x^{-2}\}) \rvert$$
     (`Papers.arxiv_2305_02303.encard_ker_le_encard_cayleyBusemannBoundary_sq`), which suffices directly for the
     proof of Lemma 3.1 (`Papers.arxiv_2305_02303.isVirtuallyZ_of_forall_cayleyBusemannBoundary_finite`) and Theorem
     1.3 (`Papers.arxiv_2305_02303.isVirtuallyZ_tfae`) with zero added hypotheses.

## Source & Attribution

- **Title**: *Groups with finitely many Busemann points*
- **Author(s)**: Liran Ron-George, Ariel Yadin
- **Copyright**: Copyright © 2023 Liran Ron-George, Ariel Yadin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.02303 (`arXiv:2305.02303`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** None (Conjectures 1.1, 1.2, and 1.4, and Question 2.4 are defined as `Prop` predicates in `Papers.arxiv_2305_02303.CayleyAction` and are never assumed in any theorem).

## Formalization Context

Every proved theorem, proposition, lemma, and example in `arXiv:2305.02303v1` is formalized inside `namespace Papers.arxiv_2305_02303` with zero `sorry`s. One local hypothesis discrepancy in Lemma 3.5 when $\lvert x \rvert_S = 1$ is documented in [Formalization Notes](#formalization-notes) alongside a counterexample on $\mathbb{Z} \times (\mathbb{Z} / 3\mathbb{Z})$ (`Papers.arxiv_2305_02303.lemma35_counterexample_intProdZMod3`), the sharp amended statement under $2 \le \lvert x \rvert_S$ (`Papers.arxiv_2305_02303.encard_ker_le_encard_cayleyBusemannBoundary_of_two_le_wordLength`), and the unconditional $x^2$ specialization (`Papers.arxiv_2305_02303.encard_ker_le_encard_cayleyBusemannBoundary_sq`) that establishes Lemma 3.1 and Theorem 1.3 in full generality without additional hypotheses.

## Mathematical Summary

For a finitely generated group $G$ with finite symmetric generating set $S$, the Cayley graph $\Gamma(G, S)$ embeds into the compact pointwise-convergence space $L(G, S)$ of basepoint-normalized $1$-Lipschitz functions $G \to \mathbb{R}$ via the Busemann functions $b_x(y) = d_S(x, y) - d_S(x, 1)$. Its boundary $\partial \Gamma(G, S) = \overline{\Gamma(G, S)} \setminus \{b_x : x \in G\}$ is the *horofunction boundary*, and the closure $\partial_b \Gamma(G, S)$ of limits of infinite geodesic rays is the *Busemann boundary*.

The main theorem (`Papers.arxiv_2305_02303.isVirtuallyZ_tfae` and `Papers.arxiv_2305_02303.cayleyHoroboundary_eq_cayleyBusemannPoints_of_isVirtuallyZ`) proves that for an infinite finitely generated group $G$, the following are equivalent:

1. $G$ is virtually $\mathbb{Z}$ (`Papers.arxiv_2305_02303.IsVirtuallyZ G`);
2. for every finite symmetric generating set $S$ of $G$, the Busemann boundary $\partial_b \Gamma(G, S)$ (`Papers.arxiv_2305_02303.cayleyBusemannBoundary S`) is finite;
3. for every finite symmetric generating set $S$ of $G$, the horofunction boundary $\partial \Gamma(G, S)$ (`Papers.arxiv_2305_02303.cayleyHoroboundary S`) is finite;

and moreover, whenever $G$ is virtually $\mathbb{Z}$, every horofunction in $\partial \Gamma(G, S)$ is a Busemann point (`Papers.arxiv_2305_02303.cayleyHoroboundary S = Papers.arxiv_2305_02303.cayleyBusemannPoints S`).

## Section-to-Module Mapping

| Paper Section / Result | Module | Main Lean Declarations |
|:--- |:--- |:--- |
| Section 1, Conjectures 1.1 & 1.2 | `CayleyAction.lean` | `Papers.arxiv_2305_02303.PolyGrowthFiniteHoroboundaryOrbitFor`, `Papers.arxiv_2305_02303.PolyGrowthFiniteHoroboundaryOrbitConjecture`, `Papers.arxiv_2305_02303.WeakGapFiniteHoroboundaryOrbitFor`, `Papers.arxiv_2305_02303.WeakGapFiniteHoroboundaryOrbitConjecture` |
| Section 1.1, Horoboundaries, geodesics & König's lemma | `Defs.lean`, `GraphHoroboundary.lean`, `VirtuallyZ.lean`, `GeodesicLemmas.lean` | `Papers.arxiv_2305_02303.horofunctionSpace`, `Papers.arxiv_2305_02303.busemannFun`, `Papers.arxiv_2305_02303.horoboundary`, `Papers.arxiv_2305_02303.IsFiniteGeodesic`, `Papers.arxiv_2305_02303.IsInfiniteGeodesic`, `Papers.arxiv_2305_02303.exists_isInfiniteGeodesic_of_infinite`, `Papers.arxiv_2305_02303.busemannPoints`, `Papers.arxiv_2305_02303.busemannBoundary`, `Papers.arxiv_2305_02303.IsBiInfiniteCayleyGeodesic`, `Papers.arxiv_2305_02303.exists_isBiInfiniteCayleyGeodesic`, `Papers.arxiv_2305_02303.two_le_encard_cayleyBusemannPoints`, `Papers.arxiv_2305_02303.IsVirtuallyZ` |
| Section 1.1, Theorem 1.3 | `MainTheorem.lean`, `LinearGrowth.lean` | `Papers.arxiv_2305_02303.isVirtuallyZ_tfae`, `Papers.arxiv_2305_02303.isVirtuallyZ_iff_forall_cayleyBusemannBoundary_finite`, `Papers.arxiv_2305_02303.isVirtuallyZ_iff_forall_cayleyHoroboundary_finite`, `Papers.arxiv_2305_02303.cayleyHoroboundary_eq_cayleyBusemannPoints_of_isVirtuallyZ`, `Papers.arxiv_2305_02303.isSymmetricGeneratingSet_dihedralGroup_zero_sr_pair` |
| Section 1.1, Conjecture 1.4 | `CayleyAction.lean` | `Papers.arxiv_2305_02303.ExistsFiniteBusemannBoundaryFor`, `Papers.arxiv_2305_02303.ExistsFiniteBusemannBoundaryConjecture` |
| Section 2, Proposition 2.1 | `Defs.lean`, `CayleyAction.lean` | `Papers.arxiv_2305_02303.horofunctionAct`, `Papers.arxiv_2305_02303.continuous_horofunctionAct`, `Papers.arxiv_2305_02303.horofunctionAct_cayleyBusemannFun`, `Papers.arxiv_2305_02303.horofunctionAct_mem_cayleyHoroboundary`, `Papers.arxiv_2305_02303.horofunctionAct_mem_cayleyBusemannBoundary` |
| Section 2, Proposition 2.2 | `CayleyAction.lean` | `Papers.arxiv_2305_02303.tendsto_wordLength_atTop_of_tendsto_cayleyHoroboundary`, `Papers.arxiv_2305_02303.exists_wordLength_eq_and_apply_eq_neg_of_tendsto_atTop`, `Papers.arxiv_2305_02303.not_bddBelow_range_of_mem_cayleyHoroboundary` |
| Section 2, Proposition 2.3, subgroup $F$, & Question 2.4 | `Defs.lean`, `CayleyAction.lean`, `GeodesicLemmas.lean` | `Papers.arxiv_2305_02303.horofunctionStabilizer`, `Papers.arxiv_2305_02303.horofunctionStabilizerIntHom`, `Papers.arxiv_2305_02303.horofunctionStabilizerMulIntHom`, `Papers.arxiv_2305_02303.horofunctionPointwiseStabilizer`, `Papers.arxiv_2305_02303.horofunctionZeroSubgroup`, `Papers.arxiv_2305_02303.exists_wordLength_le_of_subset_horofunctionZeroSubgroup`, `Papers.arxiv_2305_02303.finite_horofunctionZeroSubgroup_of_fg`, `Papers.arxiv_2305_02303.HoroboundaryZeroSubgroupFGQuestion`, `Papers.arxiv_2305_02303.HoroboundaryZeroSubgroupAlwaysFGQuestion` |
| Section 3, Lemma 3.1 | `FiniteBusemann.lean` | `Papers.arxiv_2305_02303.isVirtuallyZ_of_forall_cayleyBusemannBoundary_finite` |
| Section 3, Lemma 3.2 | `GraphHoroboundary.lean`, `CayleyAction.lean` | `Papers.arxiv_2305_02303.tendsto_busemannFun_geodesicLimit`, `Papers.arxiv_2305_02303.geodesicLimit_mem_horoboundary`, `Papers.arxiv_2305_02303.eventually_geodesicLimit_apply_eq_neg_dist`, `Papers.arxiv_2305_02303.geodesicLimit_apply_eq_neg_of_zero_eq`, `Papers.arxiv_2305_02303.geodesicLimit_eq_of_infinite_inter` |
| Section 3, Lemma 3.3 | `GeodesicLemmas.lean` | `Papers.arxiv_2305_02303.exists_mem_cayleyBusemannPoints_and_apply_eq_neg_wordLength_of_finiteIndex`, `Papers.arxiv_2305_02303.exists_mem_cayleyBusemannBoundary_and_apply_eq_neg_wordLength_of_finiteIndex` |
| Section 3, Lemma 3.4 | `GeodesicLemmas.lean` | `Papers.arxiv_2305_02303.wordLength_pow_eq_mul_of_lipschitz_hom`, `Papers.arxiv_2305_02303.wordLength_union_pair_pow_eq`, `Papers.arxiv_2305_02303.isInfiniteGeodesic_mul_pow_union_pair`, `Papers.arxiv_2305_02303.exists_isInfiniteGeodesic_mul_wordLength_eq_pow` |
| Section 3, Lemma 3.5 | `FiniteBusemann.lean`, `Lemma35Counterexample.lean` | `Papers.arxiv_2305_02303.encard_ker_le_encard_cayleyBusemannBoundary_of_two_le_wordLength`, `Papers.arxiv_2305_02303.encard_ker_le_encard_cayleyBusemannBoundary_sq`, `Papers.arxiv_2305_02303.lemma35_counterexample_intProdZMod3` |
| Section 4, Proposition 4.1 | `Defs.lean`, `LinearGrowth.lean` | `Papers.arxiv_2305_02303.HasLinearGrowth`, `Papers.arxiv_2305_02303.encard_busemannBoundary_le_liminf_sphere`, `Papers.arxiv_2305_02303.finite_busemannBoundary_of_hasLinearGrowth` |
| Section 4, Example 4.2 (`grove.pdf`) | `Defs.lean`, `GroveExample.lean` | `Papers.arxiv_2305_02303.groveGraph`, `Papers.arxiv_2305_02303.dist_groveGraph_of_lt`, `Papers.arxiv_2305_02303.groveHorofunction`, `Papers.arxiv_2305_02303.tendsto_groveGraph_spine_busemann`, `Papers.arxiv_2305_02303.horoboundary_groveGraph_eq_singleton`, `Papers.arxiv_2305_02303.exists_groveGraph_horoboundary_encard_eq_one_and_ball_ge` |
| Section 4, Theorem 4.3 | `LinearGrowth.lean` | `Papers.arxiv_2305_02303.cayleyHoroboundary_eq_cayleyBusemannPoints_of_isVirtuallyZ`, `Papers.arxiv_2305_02303.cayleyHoroboundary_eq_cayleyBusemannBoundary_of_isVirtuallyZ` |
