# On the Difficulty of Intersection Checking with Polynomial Zonotopes

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yushen Huang, Ertai Luo, Stanley Bak, and Yifan Sun, *"On the Difficulty of Intersection Checking with Polynomial Zonotopes"* (`arXiv:2305.09901v2`).

## Formalization Notes

1. **Negative-branch sign in Example 3 and Eq. (9) (`convergence_analysis.tex`, Section 5, lines 76–96 of `arXiv:2305.09901v2`)**
   - **Compiled statement**: For the 1-dimensional polynomial zonotope $\mathcal{PZ} = \{\alpha_1^E \mid \alpha_1 \in [-1, 1]\}$ with $G_D = [1]$ and exponent $E \ge 1$, Example 3 writes the split binomial expansion (Eq. (9))
     $$\left(\pm \frac{1+\alpha}{2}\right)^{E} = \frac{\pm 1}{2^E} + \frac{1}{2^{E}}\sum_{j=1}^{E} \binom{E}{j} (\pm 1)^j\alpha_k^j$$
     and deduces the negative-branch dependent generator matrix
     $$G_D^{2,1} = \frac{1}{2^E} \begin{bmatrix} -\binom{E}{1}, & \binom{E}{2}, & \cdots, & (-1)^E\binom{E}{E} \end{bmatrix}.$$
   - **Note**: Expanding $\left(-\frac{1+\alpha}{2}\right)^E = \frac{(-1)^E}{2^E}(1 + \alpha)^E = \frac{(-1)^E}{2^E} + \frac{(-1)^E}{2^E}\sum_{j=1}^E \binom{E}{j}\alpha^j$ shows that every term in the negative branch carries the uniform factor $(-1)^E / 2^E$ (and $\alpha^j$, without $(-1)^j$). Specifically:
     1. The constant term (which shifts the split center) is $(-1)^E / 2^E$ rather than $-1 / 2^E$; when $E$ is even, $(-1)^E / 2^E = +1 / 2^E > 0$.
     2. The dependent generator entries are $\frac{(-1)^E}{2^E}\binom{E}{j}$ (all sharing the common sign $(-1)^E$) rather than $\frac{(-1)^j}{2^E}\binom{E}{j}$ with alternating signs.
     3. Because $|(-1)^E| = |(-1)^j| = 1$, the subsequent norm identity $\|G_D^{j,1}\|_1 = 1 - 1/2^E$ in Example 3 and the downstream contraction and convergence proofs (Lemma 2 on one-round contraction, Corollary 2 on multi-step contraction, and Theorem 2 on cyclical-splitting convergence) are unaffected.
   - **Formalization in `Papers/arxiv_2305_09901/Convergence.lean`**:
     - **Counterexamples on the genuine polynomial zonotope carrier `singlePowerPZ`**:
       - `example3_minus_sign_counterexample` proves that for $E = 2$ and $\alpha = 1$, `(-(1 + (1 : ℝ)) / 2) ^ 2 ≠ paperRHS 2 1` ($1 \neq 1/4$).
       - `singlePowerPZ_two_splitRight_center` proves that on `(singlePowerPZ 2).splitRight 0` (the genuine 1-dimensional carrier $\mathcal{PZ} = \{\alpha_0^2 \mid \alpha_0 \in [-1, 1]\}$), the split center is `![1 / 4]` (`≠ ![-1 / 4]`).
       - `singlePowerPZ_two_splitRight_depGen` proves that `(singlePowerPZ 2).splitRight 0` has positive dependent generator entries `1 / 2` and `1 / 4`, with no entry equal to `-1 / 2`.
     - **Amended statements**:
       - `example3_minus_repaired` proves the exact identity
         `(-(1 + α) / 2) ^ E = (-1 : ℝ) ^ E / (2 : ℝ) ^ E + ((-1 : ℝ) ^ E / (2 : ℝ) ^ E) * ∑ j ∈ Finset.Icc 1 E, (E.choose j : ℝ) * α ^ j`.
       - `matrixOneNorm_singlePowerPZ_splitLeft` and `matrixOneNorm_singlePowerPZ_splitRight` prove $\|G_D^{j,1}\|_1 = 1 - 1/2^E$ for all $E \ge 1$ on both branches.

## Source & Attribution

- **Title**: *On the Difficulty of Intersection Checking with Polynomial Zonotopes*
- **Author(s)**: Yushen Huang, Ertai Luo, Stanley Bak, Yifan Sun
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2305.09901 (`arXiv:2305.09901v2`); arXiv eess.SY (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: Full formalization of Sections 2–5 of `arXiv:2305.09901v2`:
  - **Section 2 (`Defs.lean`)**: Zonotopes (`Zonotope`), sparse polynomial zonotopes (`PolynomialZonotope`), Minkowski sum decomposition $\mathcal{PZ} = \mathcal{Z}_I \oplus \mathcal{PZ}_D$ (`PolynomialZonotope.toSet_eq_add`), $\ell_1$-normed embeddings (`toSetLp`), and Example 1 (`example1PZ`).
  - **Section 3 (`Optimization.lean`, `EdgeBipartization.lean`, `BitEncoding.lean`, `ComplexityVerifier.lean`, `Complexity.lean`)**: Linear optimization decomposition and attainment (`PolynomialZonotope.sInf_dotProduct_eq_add`, `PolynomialZonotope.exists_mem_dotProduct_eq_sInf`), halfspace disjointness (`PolynomialZonotope.disjoint_halfspace_iff_lt_sInf`), Example 2 (`example2Halfspace`), multi-affine and bilinear corner attainment (`multiAffineEval_attains_corner`, `PolynomialZonotope.IsBilinear.sInf_dotProduct_eq`), Minimum Edge-Deletion Graph Bipartization $\mathrm{NP}$-completeness (`edgeBipartizationLanguage_isNPComplete`), variational reduction (`bipartiteOptPZ`, `minEdgeDeletionBipartite_eq_add_sInf`), Turing-machine bit-string encoding and $\mathrm{NP}$ membership (`bilinearPZOptLanguage_inNP`), polynomial-time Karp reduction and unconditional $\mathrm{NP}$-completeness of bilinear polynomial zonotope linear optimization (`edgeBipartizationToBilinearPZOpt`, `bilinearPZOptLanguage_isNPComplete`, Theorem 1), and unconditional $\mathrm{NP}$-completeness / $\mathrm{NP}$-hardness of bilinear and general polynomial zonotope halfspace intersection checking (`bilinearPZHalfspaceLanguage_isNPComplete`, `pzHalfspaceLanguage_isNPHard`, Corollary 1).
  - **Section 4 (`Refinement.lean`)**: Zonotope overapproximation (`PolynomialZonotope.zonotopeApprox`, `PolynomialZonotope.subset_zonotopeApprox`), factor bisection (`PolynomialZonotope.splitWithSign`, `splitLeft`, `splitRight`), exact split union identity (`PolynomialZonotope.toSet_eq_splitLeft_union_splitRight`), strict non-monotonicity counterexample (`pzNonMono`, `pzNonMono_zonotopeApprox_ssubset_union`, `pzNonMono_hausdorffDist_lt`), and exponential divergence of overapproximation error on odd Chebyshev polynomials (`chebyshevOddPZ`, `chebyshevOddPZ_hausdorffDist_ge`, `tendsto_chebyshevOddPZ_hausdorffDist`).
  - **Section 5 (`Convergence.lean`)**: Entry-wise matrix $1$-norm (`matrixOneNorm`), $\ell_1$ Hausdorff error bound (`PolynomialZonotope.hausdorffDist_zonotopeApprox_le`), Example 3 negative-branch sign counterexamples and amended identity (`singlePowerPZ`, `example3_minus_sign_counterexample`, `example3_minus_repaired`), general and cyclical splitting trees (`schedSplit`, `cycSplit`), 1-D binomial-split Markov kernel (`coordWeight`), cyclical contraction and convergence (`PolynomialZonotope.matrixOneNorm_cycSplit_le`, `PolynomialZonotope.tendsto_hausdorffDist_cycSplit`), and fair-splitting convergence (`IsFairSchedule`, `PolynomialZonotope.tendsto_hausdorffDist_schedSplit_of_isFair`).

## Section-to-Module Mapping

| Paper Section | Source File (`arXiv:2305.09901v2`) | Lean Module | Key Declarations |
| --- | --- | --- | --- |
| §2 Preliminaries | `prelimary.tex` | `Papers/arxiv_2305_09901/Defs.lean` | `Zonotope`, `PolynomialZonotope`, `PolynomialZonotope.toSet_eq_add`, `example1PZ` |
| §3 Problem Formulation (Opt. & Variational) | `problem_formulation.tex` | `Papers/arxiv_2305_09901/Optimization.lean` | `PolynomialZonotope.sInf_dotProduct_eq_add`, `PolynomialZonotope.disjoint_halfspace_iff_lt_sInf`, `multiAffineEval_attains_corner`, `PolynomialZonotope.IsBilinear.sInf_dotProduct_eq`, `bipartiteOptPZ`, `minEdgeDeletionBipartite_eq_add_sInf` |
| §3 Problem Formulation (Edge Bipartization) | `problem_formulation.tex` | `Papers/arxiv_2305_09901/EdgeBipartization.lean` | `EdgeBipartizationInstance`, `edgeBipartizationLanguage`, `edgeBipartizationLanguage_inNP`, `threeSATToEdgeBipartization`, `edgeBipartizationLanguage_isNPComplete` |
| §3 Problem Formulation (Bit & Fraction Arith.) | `problem_formulation.tex` | `Papers/arxiv_2305_09901/BitEncoding.lean` | `natBits`, `sgnBits`, `encodeListBits`, `extractTok`, `revPairDecode`, `encTokPair`, `packFrac`, `fracIterAdd`, `dotCol`, `ValidFrac` |
| §3 Problem Formulation ($\mathrm{NP}$ Verifier) | `problem_formulation.tex` | `Papers/arxiv_2305_09901/ComplexityVerifier.lean` | `RatPolynomialZonotope`, `PZOptInstance`, `encodePZOptInstance`, `encodePZOptInstance_injective`, `bilinearPZOptLanguage`, `bilinearPZOptLanguage_inNP` |
| §3 Problem Formulation ($\mathrm{NP}$-Completeness) | `problem_formulation.tex` | `Papers/arxiv_2305_09901/Complexity.lean` | `rowMajorEdgeList`, `rowMajorBipartiteOptPZ`, `edgeBipartizationToBilinearPZOpt`, `bilinearPZOptLanguage_isNPComplete`, `RatHalfspace`, `PZHalfspaceInstance`, `bilinearPZHalfspaceLanguage_isNPComplete`, `pzHalfspaceLanguage_isNPHard` |
| §4 Polynomial Zonotope Refinement | `polynomial_zonotope_refinement.tex` | `Papers/arxiv_2305_09901/Refinement.lean` | `PolynomialZonotope.zonotopeApprox`, `PolynomialZonotope.subset_zonotopeApprox`, `PolynomialZonotope.splitWithSign`, `PolynomialZonotope.toSet_eq_splitLeft_union_splitRight`, `pzNonMono_hausdorffDist_lt`, `tendsto_chebyshevOddPZ_hausdorffDist` |
| §5 Guaranteeing Convergence | `convergence_analysis.tex` | `Papers/arxiv_2305_09901/Convergence.lean` | `matrixOneNorm`, `PolynomialZonotope.hausdorffDist_zonotopeApprox_le`, `PolynomialZonotope.contractionFactor`, `PolynomialZonotope.cycSplit`, `PolynomialZonotope.matrixOneNorm_cycSplit_le`, `PolynomialZonotope.tendsto_hausdorffDist_cycSplit`, `IsFairSchedule`, `PolynomialZonotope.tendsto_hausdorffDist_schedSplit_of_isFair` |
| Umbrella Export | `main.tex` | `Papers/arxiv_2305_09901/` | Re-exports all eight modules under `Papers.arxiv_2305_09901` |
