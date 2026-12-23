# Formalization of `arXiv:2301.09457v3`: *Blocking sets, minimal codes and trifferent codes*

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Standalone Lean 4 formalization of the exact, self-contained equivalences in Anurag Bishnoi,
Jozefien D'haeseleer, Dion Gijswijt and Aditya Potukuchi's *Blocking sets, minimal codes and
trifferent codes* (`arXiv:2301.09457v3`). It covers three parts of the paper:

- **Blocking sets (§1, §2.3).** This part defines affine `s`-blocking sets and strong
  `t`-blocking sets. It proves Lemma 1.2: a set `𝓛` of points of `PG(k − 1, q)` is a strong
  `(s − 1)`-blocking set iff the union `B = ⋃_{ℓ ∈ 𝓛} ℓ` of its lines is an affine `s`-blocking
  set.
- **Minimal codes (§2.2–2.3).** This part defines minimal linear codes (Definition 2.11).
- **Linear trifferent codes (§6).** Theorem 6.1 says that a rank-`k` matrix `G ∈ 𝔽_3^{k × n}`
  has a trifferent row space iff `{0} ∪ B ∪ −B` is a `2`-blocking set in `𝔽_3^k`, where `B` is
  the set of columns. Theorem 6.2 says that a linear code `C ⊆ 𝔽_3^n` is trifferent iff it is
  minimal.

## Source & Attribution

- **Title**: *Blocking sets, minimal codes and trifferent codes*
- **Author(s)**: Anurag Bishnoi, Jozefien D'haeseleer, Dion Gijswijt, Aditya Potukuchi
- **Copyright**: Copyright © 2023 Anurag Bishnoi, Jozefien D'haeseleer, Dion Gijswijt, Aditya
  Potukuchi (retained under CC BY 4.0).
- **Source**: <https://arxiv.org/abs/2301.09457> (`arXiv:2301.09457v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (<https://creativecommons.org/licenses/by/4.0/>, legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: These Lean 4 modules and this `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Scope

This is a **partial** formalization. The paper's headline results are bounds on `b_q(k, s)`,
`b*_q(k, 1)` and `T_L(n)`. They are probabilistic, asymptotic, or rest on the MRRW bound and
on explicit constructions from other papers, and they are not formalized here. The following are
**out of scope**:

- the upper bound on affine blocking sets (Theorem 1.1, §3, including Lemmas 2.2–2.6 and 3.1 on
  `q`-binomial counts), and the bounds on strong blocking sets (Theorems 1.3 and 1.4, §3–§4,
  including Lemma 4.1);
- the bounds on linear trifferent codes (Theorem 1.5, §6.1–6.2) and Corollary 6.3, which is
  stated in terms of the extremal functions `T_L(n)` and `b*_3(k, 1)`;
- the explicit constructions (Theorems 1.6 and 1.7, §5, §6.3);
- results the paper cites rather than proves: the MRRW bound (Theorem 2.10), the
  code/point-set correspondence (Lemma 2.14), the equivalence of minimal codes and strong
  blocking sets (Theorem 2.15), and Theorems 2.17 and 2.19.

Conventions:

- The points of `PG(V)` are modelled as the `1`-dimensional subspaces of `V`, as in the paper.
  The span `⟨𝓛 ∩ W⟩` is the supremum of the points of `𝓛` contained in `W`.
- An affine subspace of codimension `s` is written `u + V₀`, where `V₀` is a linear subspace of
  codimension `s` (`IsBlocking`). `isBlocking_iff_affineSubspace` shows that this agrees with
  Mathlib's `AffineSubspace`.
- Lemma 1.2 is proved over an arbitrary field and finite-dimensional vector space, not only
  `𝔽_q^k`. It is stated with `s = t + 1` (so `s ≥ 1`, as the lemma requires).

## Main Results

| Source Result | Lean Declaration |
| :--- | :--- |
| Affine `s`-blocking set (§1) | `Papers.arxiv_2301_09457.IsBlocking`, `Papers.arxiv_2301_09457.isBlocking_iff_affineSubspace` |
| Points of `PG(k − 1, q)` and `⋃_{ℓ ∈ 𝓛} ℓ` (§1, §2) | `Papers.arxiv_2301_09457.IsPointSet`, `Papers.arxiv_2301_09457.lineUnion` |
| Definitions 2.12 and 2.21 (strong (`t`-)blocking set; `t = 1` is Definition 2.12) | `Papers.arxiv_2301_09457.IsStrongBlocking` |
| Lemma 1.2 (`lem:equivalence_strong_affine`) | `Papers.arxiv_2301_09457.lemma_1_2` |
| Definition 2.11 (minimal code) | `Papers.arxiv_2301_09457.IsMinimalCode` |
| Trifferent code (§1, §6) | `Papers.arxiv_2301_09457.IsTrifferent` |
| Columns and row space of `G` (§6) | `Papers.arxiv_2301_09457.columns`, `Papers.arxiv_2301_09457.rowSpace` |
| Theorem 6.1 (`thm:triff_to_block`) | `Papers.arxiv_2301_09457.theorem_6_1` |
| Theorem 6.2 (`thm:equivalence_triff_min`) | `Papers.arxiv_2301_09457.theorem_6_2` |

Non-vacuity witnesses are in `Papers/arxiv_2301_09457/NonVacuity.lean`. The set of all points of
`PG(V)` is a nonempty point set that is strong `t`-blocking for every `t`
(`lemma_1_2_hyps`, `lemma_1_2_concrete_hyps`). The `[4, 2, 3]_3` tetracode generator matrix `tetracodeG` in `𝔽_3^{2 × 4}` has rank `2`, `2`-blocking `{0} ∪ B ∪ -B`, and a trifferent, minimal row space (`theorem_6_1_hyps`).

## Formalization Notes

1. **Theorem 6.1, `2`-blocking => trifferent implication: the case `v = −u` and `k = 1`.** The proof writes the
   two nonzero codewords as `uᵀG` and `vᵀG` and claims that
   `S = {x : uᵀx = 1, vᵀx = −1}` contains an affine subspace of codimension `2`. If `u` and `v`
   are linearly independent, `S` is itself such a subspace. Otherwise `v = −u`, and `S` is the
   affine hyperplane `uᵀx = 1`. This hyperplane contains an affine subspace of codimension `2`
   only when `k ≥ 2`. For `k = 1` the `2`-blocking hypothesis is vacuous, so the argument does
   not apply. The statement is still correct: when `v = −u`, any coordinate `i` with
   `(uᵀG)_i ≠ 0` separates `0`, `uᵀG` and `−uᵀG`. The formal proof (`exists_col_of_isBlocking`)
   handles the dependent case this way, for every `k`.

2. **Typos in the proof of Theorem 6.1.** In the `2`-blocking => trifferent implication, `{uᵀb, vᵀv} = {−1, 1}`
   should read `{uᵀb, vᵀb} = {−1, 1}`, and `x ∈ 𝔽_3^m` should read `x ∈ 𝔽_3^k`.

3. **Lemma 1.2, forward implication.** The proof says it suffices to treat translates `V + u`
   with `u ∉ V`. This uses `0 ∈ B`, that is, `𝓛 ≠ ∅`. The formal proof obtains a point of `𝓛`
   from the strong blocking property, applied to the codimension-`(s − 1)` subspace `V + ⟨w⟩`
   for any `w ∉ V`.

4. **Trifferent codes.** §1 defines trifferent codes by requiring a coordinate where the three
   codewords take pairwise distinct values. §6 instead requires `{x_i, y_i, z_i} = 𝔽_3`. Over
   `𝔽_3` the two are equivalent, and `IsTrifferent` uses the first form. Theorem 6.2 is proved
   for codes indexed by an arbitrary type, and `IsMinimalCode` is defined over any commutative
   ring.
