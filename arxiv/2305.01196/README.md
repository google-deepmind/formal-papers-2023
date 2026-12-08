# `arxiv-2305.01196`: On Simultaneous Similarity of Families of Commuting Operators

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Sherwin Kouchekian and Boris Shekhtman,
*On simultaneous similarity of families of commuting operators*, Proc. Amer. Math. Soc. (2023),
`arXiv:2305.01196v1` (`main.tex`).

## Source & Attribution

- **Title**: *On simultaneous similarity of families of commuting operators*
- **Author(s)**: Sherwin Kouchekian, Boris Shektman
- **Copyright**: Copyright © 2023 Sherwin Kouchekian, Boris Shektman (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.01196 (`arXiv:2305.01196v1`); DOI: https://doi.org/10.1090/proc/16594; Proceedings of the American Mathematical Society (Rank #83)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Completeness

Every compiled definition, lemma, theorem, corollary, example, and remark in
`main.tex` (`arXiv:2305.01196v1`, Sections 1–4) is formalized in
`Papers.arxiv_2305_01196` under standard Lean axioms with `0 sorry`s. Two unstated hypotheses in
the setup preceding the first Section 4 corollary are documented with compiling Lean counterexamples
and sharp repaired statements in `## Formalization Notes` below.

## Formalization Notes

No mathematical discrepancies arise in Sections 1–3 (, ,
, , the Cayley–Hamilton infinitude remark, and
) or in the second corollary of Section 4
(`main.tex`, lines 353–370; line 358 writes "cyclic $m$-tuple" in
prose for the $N$-tuple $(e_1, \dots, e_N)$).

In Section 4 (`main.tex`, `arXiv:2305.01196v1`, lines 328–350),
the setup preceding the first corollary characterizes $(\mathscr{X}(\Omega), \|\cdot\|_\mathscr{X})$
simply as a Banach space of holomorphic functions on a nonempty open set $\Omega \subseteq \mathbb{C}^m$
in which $\mathbb{C}[\mathbf{z}]$ is dense, and then defines coordinate multiplication
$M_{z_j} : f(\mathbf{z}) \mapsto z_j f(\mathbf{z})$ as a commuting $m$-tuple of bounded operators
on $\mathscr{X}(\Omega)$. Two independent hypotheses are needed for $M_{z_j}$ to define bounded
linear operators on $\mathscr{X}(\Omega)$:

1. **Algebraic invariance ($z_j f \in \mathscr{X}(\Omega)$ for all $f \in \mathscr{X}(\Omega)$)**:
   - *Source location*: `main.tex` (`arXiv:2305.01196v1`), Section 4,
     lines 328–335.
   - *Counterexample*: Take $m = 1$ and $\Omega = \mathbb{D} = \{z \in \mathbb{C}^1 : |z_0| < 1\}$,
     and consider the factorial-weighted Hardy Hilbert space $H^2(\beta)$ (`Complex.WeightedHardySpace`
     with $\beta_n = (n!)^2$) of entire functions
     $$
     \mathscr{X} = \Bigl\{ f(z) = \sum_{n=0}^{\infty} a_n z_0^n : \sum_{n=0}^{\infty} |n!\, a_n|^2 < \infty \Bigr\}.
     $$
     Every element of $\mathscr{X}$ is holomorphic on $\mathbb{D}$, point evaluations $f \mapsto f(z)$
     are continuous for all $z \in \mathbb{D}$, and $\mathbb{C}[z_0]$ is dense in $\mathscr{X}$.
     However, taking $a_n = ((n + 1) \cdot n!)^{-1}$ yields $f_0 \in \mathscr{X}$ for which
     $z_0 f_0(z) = \sum_{n=0}^{\infty} \frac{1}{(n+1)!} z_0^{n+1} \notin \mathscr{X}$ (since
     $((n+1)! \cdot \frac{1}{(n+1)!})^2 = 1$ is not summable), so $M_{z_0}$ does not preserve
     $\mathscr{X}$ and admits no bounded linear realization on $\mathscr{X}$.
   - *Lean disproof*: `Papers.arxiv_2305_01196.exists_holomorphicFunctionSpace_not_invariant_coordMul`
     in `Papers/arxiv_2305_01196/HolomorphicErrata.lean`.

2. **Boundedness of $M_{z_j}$ (or continuity of point evaluations via the Closed Graph Theorem)**:
   - *Source location*: `main.tex` (`arXiv:2305.01196v1`), Section 4,
     lines 328–350.
   - *Counterexample*: Even if algebraic invariance ($\forall f \in \mathscr{X}(\Omega), z_j f \in
     \mathscr{X}(\Omega)$) is added, point evaluations need not be continuous. Over $\Omega = \mathbb{D}
     \subset \mathbb{C}^1$, let $W$ be an algebraic direct-sum complement of $P = \mathbb{C}[z_0]$ in
     $H^2(\mathbb{D})$ (`Complex.PolydiscHardySpace 1`) and pull back the $H^2(\mathbb{D})$ norm
     along the linear bijection $\Phi$ acting by $\Phi(z_0^n) = n!\, z_0^n$ on $P$ and $\Phi|_W =
     \mathrm{id}_W$. The resulting Banach space has the exact same underlying holomorphic functions on
     $\mathbb{D}$, remains algebraically invariant under $f \mapsto z_0 f$, and has $P$ dense, yet
     $\|z_0^{n+1}\|' = (n + 1)\,\|z_0^n\|'$, so $M_{z_0}$ is unbounded.
   - *Lean disproof*:
     `Papers.arxiv_2305_01196.exists_holomorphicFunctionSpace_invariant_not_bounded_coordMul` in
     `Papers/arxiv_2305_01196/HolomorphicErrata.lean`.
   - *Sharp repaired statements*:
     - `Papers.arxiv_2305_01196.areSimultaneouslySimilar_coordMul_iff` (and
       `Papers.arxiv_2305_01196.areSimultaneouslySimilar_coordMul_iff_exists_cyclic`) in
       `Papers/arxiv_2305_01196/Applications.lean` assumes explicitly a bounded linear tuple
       `M : Fin m → (X →L[ℂ] X)` satisfying `∀ j f z, z ∈ Ω → (M j f) z = z j * f z` and proves the
       exact equivalence of the first Section 4 corollary.
     - `Papers.arxiv_2305_01196.exists_bounded_coordMul_of_continuous_eval` (`HolomorphicSpace.lean`)
       and `Papers.arxiv_2305_01196.exists_coordMul_areSimultaneouslySimilar_iff_of_continuous_eval`
       (`Applications.lean`) recover the unique bounded tuple `M` via the Closed Graph Theorem from
       continuous point evaluations and algebraic invariance, establishing the corollary equivalence.
     - `Papers.arxiv_2305_01196.PolydiscHardy.areSimultaneouslySimilar_coordMul_iff`,
       `Papers.arxiv_2305_01196.PolydiscHardy.areSimultaneouslySimilar_coordShift_iff`, and
       `Papers.arxiv_2305_01196.DiskHardy.areSimultaneouslySimilar_mulZ_iff` in
       `Papers/arxiv_2305_01196/Applications.lean` establish unconditional specializations on the
       canonical polydisc Hardy space `Complex.PolydiscHardySpace m`, `HardyMultidisk.HardySpace (Fin m) ℂ`,
       and `TauCeti.HardySpace`.

## Module Structure

| Module | Contents & Source Correspondence |
| :--- | :--- |
| `Papers/arxiv_2305_01196/Defs.lean` | Section 1 definitions (`IsCommutingTuple`, `AreSimultaneouslySimilar`, bounded intertwining equivalences) and Section 2 Definition 2.1 (, : `polyTupleCombination`, `polyTupleSubmodule`, `IsCyclicTuple`, `IsKCyclic`, `polyVanishingSet`, single-operator compatibility). |
| `Papers/arxiv_2305_01196/MainTheorem.lean` | Section 2 Theorem 2.2, open-mapping bijectivity characterization, intertwining transfer of cyclic $k$-tuples and $k$-cyclicity, symmetry and two-constant reformulation (`(c⁻¹, c) ↔ (c₁, c₂)`), and infinite-dimensional $\ell^2(\mathbb{N}, \mathbb{C})$ non-vacuity witness. |
| `Papers/arxiv_2305_01196/MatrixSyzygy.lean` | Section 3 Euclidean $\mathbb{C}^N$ matrix bridge (`Matrix.toEuclideanCLM`), spanning/basis cyclicity, Lemma 3.1 for both general finite-dimensional spaces and $N \times N$ matrices, Cayley–Hamilton infinitude remark, and Example 3.4 on $\mathbb{C}^2$. |
| `Papers/arxiv_2305_01196/FiniteDim.lean` | Section 3 Theorem 3.2 3-way `List.TFAE` characterization on general finite-dimensional complex normed spaces and for $N \times N$ matrices on $\mathbb{C}^N$, direct `(a) ↔ (c)` and algebraic range corollaries, and a non-degenerate `m = 2, k = 2` witness on $\mathbb{C}^3$. |
| `Papers/arxiv_2305_01196/HardyExample.lean` | Section 3 Example 3.3 on $H^2(\mathbb{D})$ (`TauCeti.HardySpace` with `DiskHardy.mulZ` and `2 • DiskHardy.mulZ`), establishing identical `{0}` vanishing sets with failure of simultaneous similarity. |
| `Papers/arxiv_2305_01196/HolomorphicSpace.lean` | Section 4 `IsHolomorphicFunctionSpace` typeclass, `polyInSpace` injectivity, Closed Graph Theorem bridge (`exists_bounded_coordMul_of_continuous_eval`), and canonical multivariate polydisc Hardy space `Complex.PolydiscHardySpace m`. |
| `Papers/arxiv_2305_01196/HolomorphicErrata.lean` | Section 4 sharpness disproofs (`exists_holomorphicFunctionSpace_not_invariant_coordMul` on `Complex.WeightedHardySpace` and `exists_holomorphicFunctionSpace_invariant_not_bounded_coordMul` on twisted `Complex.PolydiscHardySpace 1`) demonstrating independence of algebraic invariance and boundedness of coordinate multiplication. |
| `Papers/arxiv_2305_01196/Applications.lean` | Section 4 first Corollary (coordinate multiplication on Banach holomorphic function spaces + Closed Graph Theorem version + unconditional specializations on `Complex.PolydiscHardySpace m`, `HardyMultidisk.HardySpace (Fin m) ℂ`, and `TauCeti.HardySpace` + bidisk witness) and second Corollary (basis-syzygy criterion for commuting $N \times N$ matrices + $\mathbb{C}^3$ non-standard basis witness). |
| `Papers/arxiv_2305_01196/` | Top-level umbrella re-exporting all eight modules. |
