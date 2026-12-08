# Convexity Properties of Sections of 1-Symmetric Bodies and Rademacher Sums

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2312.13922v3` (*Convexity properties of sections of $1$-symmetric bodies and Rademacher sums*), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All notes below are anchored to the compiled LaTeX source `main.tex` (`arXiv:2312.13922v3`).

### 1. Section 3.2 (`lines 297–299`): Facet volume and Cauchy projection constant for `P_t`

- **Source location**: `main.tex`, `arXiv:2312.13922v3`, Section 3.2 (*Dual logarithmic Brunn-Minkowski inequality*), lines 297–299.
- **Note**: For the stretched cross-polytope $K_t = \mathrm{conv}\{\pm e^{t_j} e_j : 1 \le j \le n\} \subset \mathbb{R}^n$, the text states that each of its $2^n$ facets has $(n - 1)$-volume
  $$n \left(\sum_{j=1}^n e^{-2t_j}\right)^{1/2} e^{\sum_{j=1}^n t_j},$$
  and deduces from Cauchy's projection formula onto $(1, \dots, 1)^\perp$ that
  $$\mathrm{vol}_{n-1}(P_t) = 2^{n-1} n e^{\sum_{j=1}^n t_j} \mathbb{E}\left|\sum_{j=1}^n e^{-t_j} \varepsilon_j\right|.$$
  Two normalization factors are missing:
  1. Each orthant of $K_t$ is a scaled simplex of $n$-volume $\frac{1}{n!} e^{\sum t_j}$ and inradius $h = (\sum_j e^{-2t_j})^{-1/2}$, so the pyramid formula $\mathrm{vol}_n = \frac{1}{n} h\,\mathrm{vol}_{n-1}(\text{facet})$ gives facet $(n - 1)$-volume $\frac{n}{n!} h^{-1} e^{\sum t_j} = \frac{1}{(n - 1)!} (\sum_j e^{-2t_j})^{1/2} e^{\sum t_j}$ rather than $n (\sum_j e^{-2t_j})^{1/2} e^{\sum t_j}$.
  2. The unit normal to $(1, \dots, 1)^\perp$ in $\mathbb{R}^n$ is $\frac{1}{\sqrt{n}}(1, \dots, 1)$, introducing an additional factor of $1 / \sqrt{n}$ when pairing with the unit outer normals to the facets of $K_t$.
  Combining both factors yields the exact prefactor $\frac{2^{n-1}}{(n - 1)! \sqrt{n}}$ instead of $2^{n-1} n$. For $n = 1$, both formulas evaluate to $1$; for every $n \ge 2$, the stated formula differs from the true $(n - 1)$-volume by a factor of $n! \sqrt{n}$.
- **Lean counterexample**: `Papers.arxiv_2312_13922.stretchedCrossPolytopeDiagProj_counterexample_fin2` in [`RademacherRepresentation.lean`](Papers/arxiv_2312_13922/RademacherRepresentation.lean) proves at $n = 2$ and $t = (0, 0)$ (where $K_0 = B_1^2$ is the planar diamond and $P_0$ is the diagonal segment of length $\sqrt{2}$ on $(1, 1)^\perp$) that
  $$\mathrm{vol}_1(P_0) = \sqrt{2} \neq 4 = 2^{2-1} \cdot 2 \cdot e^0 \cdot \mathbb{E}|\varepsilon_1 + \varepsilon_2|.$$
- **Amended formula and downstream conclusion**: `Papers.arxiv_2312_13922.volume_real_stretchedCrossPolytopeDiagProj` in [`RademacherRepresentation.lean`](Papers/arxiv_2312_13922/RademacherRepresentation.lean) establishes the exact formula for all $n \ge 1$ and $t \in \mathbb{R}^n$:
  $$\mathrm{vol}_{n-1}(P_t) = \frac{2^{n-1}}{(n - 1)! \sqrt{n}} e^{\sum_{j=1}^n t_j} \mathbb{E}\left|\sum_{j=1}^n e^{-t_j} \varepsilon_j\right|.$$
  Because the corrected constant factor is positive and independent of $t$, the log-convexity conclusion of Section 3.2 (`t ↦ log vol_{n-1}(P_t)` is convex iff `t ↦ log E|∑ e^{-t_j} ε_j|` is convex, and hence is proved convex for all $n \ge 1$) holds intact (`Papers.arxiv_2312_13922.convexOn_log_volume_real_stretchedCrossPolytopeDiagProj`).

## Source & Attribution

- **Title**: Convexity properties of sections of $1$-symmetric bodies and Rademacher sums
- **Author(s)**: Joseph Kalarickal, David Rotunno, Salil Singh, Tomasz Tkocz
- **Copyright**: Copyright © 2024 Joseph Kalarickal, David Rotunno, Salil Singh, Tomasz Tkocz (retained under CC BY 4.0).
- **Source**: <https://arxiv.org/abs/2312.13922> (`arXiv:2312.13922v3`; published in *Proc. Amer. Math. Soc. Ser. B* **12** (2025), 187–196)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: These Lean 4 modules, and `README.md` are an AI-generated formalization adapted from the source preprint, translating its definitions, theorem statements, and proofs into Lean 4 and documenting one constant discrepancy in `## Formalization Notes`.
- **Non-Endorsement Notice**: No endorsement by or affiliation with the original authors or licensors is implied.

## Scope & Overview

All formalizable definitions, theorems, lemmas, and corollaries from `main.tex` (`arXiv:2312.13922v3`) are proved under standard Lean axioms inside `namespace Papers.arxiv_2312_13922`, including Busemann's Intersection Body Theorem (`Theorem 2`), Schur-concavity of weighted central section volumes of $1$-symmetric convex bodies (`Theorem 1`), $\ell_\infty$-monotonicity of the Busemann norm (`Theorem 6`), log-convexity of $L^p$ norms of Rademacher and symmetric sums (`Theorem 3`, `Corollary 5`), the separable Hilbert space extension (`Corollary 7`), and the maximum representation of $L^1$ Rademacher sums (`Lemma 8`, `Corollary 9`).

The Section 3.2 open conjecture (`t ↦ -log E[|e^{t₁}ξ₁ + ⋯ + e^{tₙ}ξₙ|^{-q}]` is convex on `ℝⁿ` for `0 < q ≤ 1`, with `ξ_j` i.i.d. uniform on `S² ⊆ ℝ³`) is formalized as a `Prop` predicate (`Papers.arxiv_2312_13922.SphereInvMomentLogConvexConjecture`), together with a proof of its `n = 1` base case (`Papers.arxiv_2312_13922.sphereInvMomentLogConvexConjectureAt_one`). The Section 3.2 projection-volume constant discrepancy for `P_t` is repaired with a compiling counterexample at `n = 2, t = 0` in `## Formalization Notes`.

## Section-to-Module Map

| Source section | Contents | Lean module |
|:--- |:--- |:--- |
| §1, §2.1, §3.1 (Theorem 1, Theorem 2, Theorem 6) | $1$-symmetric convex bodies, chessboard constant $\beta_K$, Schur-concavity of $V_K$, Busemann norm axioms, $\ell_\infty$ extreme-point lemma & coordinate monotonicity | [`OneSymmetricSections.lean`](Papers/arxiv_2312_13922/OneSymmetricSections.lean) |
| §2.2 (Theorem 3, Corollary 5) | Multiplicative log-convexity, Hölder duality on $A_q$, Rademacher log-convexity ($p \ge 1$), integral superposition, independent symmetric & nonnegative sums | [`RademacherLogConvex.lean`](Papers/arxiv_2312_13922/RademacherLogConvex.lean) |
| §3.3 (Corollary 7) | Gaussian embedding and vector-valued Rademacher log-convexity on arbitrary real inner product spaces (e.g., $\ell^2(\mathbb{N})$) | [`HilbertExtension.lean`](Papers/arxiv_2312_13922/HilbertExtension.lean) |
| §3.2, §3.4 (Lemma 8, Corollary 9) | Stretched cross-polytope projection formula ($P_t$), inverse-moment conjecture, finite maximum representation on $T_n$ and $\mathbb{R}_+^n$ | [`RademacherRepresentation.lean`](Papers/arxiv_2312_13922/RademacherRepresentation.lean) |
| Umbrella export | Re-exports all four paper modules | [`Papers/arxiv_2312_13922/`](Papers/arxiv_2312_13922/) |

The underlying theory of central hyperplane section maximality and Busemann's Intersection Body Theorem is formalized in `PaperLib.Geometry.Convex.Busemann.CentralSection`, `PaperLib.Geometry.Convex.Busemann.IntersectionBody`, and `PaperLib.Geometry.Convex.Busemann.IntersectionWitnesses`.
