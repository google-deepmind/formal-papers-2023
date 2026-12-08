# Linear System of Hypersurfaces Passing Through a Galois Orbit (`arXiv:2310.10361`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) of Shamil Asgarli, Dragos Ghioca, and Zinovy Reichstein, *Linear system of
hypersurfaces passing through a Galois orbit* (`arXiv:2310.10361`, compiled source
`hypersurfaces-v8.tex`, ancillary certificate
`anc/macaulay2-code.txt`).

## Formalization Notes

Reference source: Shamil Asgarli, Dragos Ghioca, and Zinovy Reichstein, *Linear system of
hypersurfaces passing through a Galois orbit*, `arXiv:2310.10361`
(`hypersurfaces-v8.tex`, published in *Research in Number Theory*,
DOI: `10.1007/s40993-024-00573-y`).

### 1. Missing lower bound $1 \le i$ in Lemma 4.1(b)

- **Source location**: `hypersurfaces-v8.tex`, Section 4, lines 337 and 345–354.
- **Note**: Line 337 introduces $N_i = \binom{n+d}{d} - \binom{n+i}{n} - \binom{n+d-i}{n}$
  for every integer $i$ between $0$ and $d$, and Lemma 4.1 states only the upper
  bound $2(i+1) \le d$ without explicitly requiring $1 \le i$. Part (b) asserts
  $N_{i+1} - N_1 \ge d - 3$, using the telescoping sum
  $N_{i+1} - N_1 = (N_{i+1} - N_i) + \dots + (N_2 - N_1)$ (lines 368–374), which presupposes
  $i \ge 1$. For $i = 0$ with $n = 2$ and $d = 4$, all standing assumptions ($n \ge 2$, $d \ge 3$)
  and $2(i+1) \le d$ hold, yet $N_{0+1} - N_1 = 0 < 4 - 3 = 1$. (Part (a) remains valid at $i = 0$.)
- **Lean counterexample**: `Papers.arxiv_2310_10361.erratum_lem_1001_zero_counterexample` and
  `Papers.arxiv_2310_10361.not_lem_1001_b_without_one_le` in
  `Papers/arxiv-2310.10361/CombinatorialBounds.lean`.
- **Formalized statement**: Adding the intended hypothesis $1 \le i$ makes part (b) true
  (`Papers.arxiv_2310_10361.lem_1001_b`), and every subsequent application of
  Lemma 4.1(b) in the paper invokes it with $i \ge 1$.

### 2. Term count and intermediate bound in the proof of Lemma 4.1(a)

- **Source location**: `hypersurfaces-v8.tex`, Section 4, lines 361–364 (proof of Lemma
  4.1(a)).
- **Note**: After rewriting
  $N_{i+1} - N_i = \sum_{j=i+2}^{d-i} \binom{n-2+j}{n-2}$, lines 363–364 state that the sum has
  $(d - i) - (i - 1) = d - 2i + 1$ terms and conclude $N_{i+1} - N_i \ge d - 2i + 1$.
  The actual number of terms in $\sum_{j=i+2}^{d-i}$ is $(d - i) - (i + 2) + 1 = d - 2i - 1$.
  For $(n, d, i) = (2, 4, 1)$, all standing assumptions ($n \ge 2$, $d \ge 3$, $1 \le i$, and
  $2(i+1) \le d$) hold, while $N_2 - N_1 = 1 < 4 - 2 \cdot 1 + 1 = 3$.
- **Lean counterexample**: `Papers.arxiv_2310_10361.erratum_lem_1001_a_proof_step_counterexample`
  and `Papers.arxiv_2310_10361.not_lem_1001_a_proof_step` in
  `Papers/arxiv-2310.10361/CombinatorialBounds.lean`.
- **Formalized statement**: The statement of Lemma 4.1(a) at line 351 already gives
  the sharp bound $N_{i+1} - N_i \ge d - 2i - 1$, proved directly in
  `Papers.arxiv_2310_10361.lem_1001_a`.

## Source & Attribution

- **Title**: *Linear system of hypersurfaces passing through a Galois orbit*
- **Author(s)**: Shamil Asgarli, Dragos Ghioca, Zinovy Reichstein
- **Copyright**: Copyright © 2023 Shamil Asgarli, Dragos Ghioca, Zinovy Reichstein (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.10361v3 (`arXiv:2310.10361v3`); DOI: https://doi.org/10.1007/s40993-024-00573-y; *Research in Number Theory*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All sections (Sections 1–8) and the six computer-assisted exceptional triples of
`hypersurfaces-v8.tex` are formalized unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms:

- **Theorem 1.1** (`Papers.arxiv_2310_10361.exists_point_not_mem_projectiveZeroSet`):
  for every field $F$ with $|F| > 2$, integers $n, d \ge 1$, and separable field extension $E/F$ of
  degree $m = \binom{n+d}{n}$, there exists a point $P \in \mathbb{P}^n(E)$ not lying on any
  degree-$d$ hypersurface defined over $F$ (equivalently, $(a_0, \dots, a_n) \in E^{n+1}$ whose
  degree-$d$ monomials are $F$-linearly independent, specializing at $n = 1$ to the Primitive
  Element Theorem).
- **Theorem 1.3** (`Papers.arxiv_2310_10361.thm_irreducible`):
  over any finite field $F$ with $|F| > 2$ and integers $d \ge 2$, $n \ge 1$, sharp maximal
  dimensions $r - 1$ and $m - 1 - r$ for completely reducible and completely irreducible
  $F$-linear systems of degree-$d$ hypersurfaces in $\mathbb{P}^n$.
- **Proposition 8.1** (`Papers.arxiv_2310_10361.prop_irreducible`) and
  **Remark 8.2**: over any algebraically closed field $F$ and integers
  $n, d \ge 2$, sharp maximal dimensions $r - 1$ and $m - r - n - 1$ for completely reducible and
  completely irreducible $F$-linear systems, proved unconditionally via Bertini's theorem for
  reducible linear systems and Segre cone dimension theory.

## Section-to-Module Mapping

All paper declarations live inside `namespace Papers.arxiv_2310_10361` and are re-exported by
`Papers/arxiv_2310_10361/`:

| Paper section | Source items | Lean module |
|:--- |:--- |:--- |
| Section 1 | Theorem 1.1, monomial restatement, $n = 1$ corollary | `Papers/arxiv-2310.10361/MainTheorem.lean` |
| Section 2 | Lemma 2.1, Proposition 2.2, Galois-orbit remark (Remark 2.3), infinite Theorem 1.1 | `Papers/arxiv-2310.10361/InfiniteCase.lean` |
| Sections 3 & 5 | Proposition 3.1, Lemma 5.1, Lemma 5.2, Proposition 3.2 | `Papers/arxiv-2310.10361/FiniteProportion.lean` |
| Section 4 | Eq. (4.1), Lemmas 4.1–4.7 | `Papers/arxiv-2310.10361/CombinatorialBounds.lean` |
| Section 6 (general) | Cafure–Matera / Schwartz–Zippel counting argument, non-exceptional Theorem 1.1 | `Papers/arxiv-2310.10361/FiniteCount.lean` |
| Section 6 (exceptional) | Triples $(2,3,3),(2,3,4),(2,3,5),(2,4,4),(2,4,5),(2,5,5)$ (`anc/macaulay2-code.txt`) | `Papers/arxiv-2310.10361/ExceptionalCases.lean` |
| Section 7 | Theorem 1.3 parts (a)–(d) | `Papers/arxiv-2310.10361/FiniteLinearSystems.lean` |
| Section 8 | Proposition 8.1 parts (a)–(d), Remark 8.2 | `Papers/arxiv-2310.10361/AlgClosedLinearSystems.lean` |

### Shared Library Prerequisites (`PaperLib`)

Reusable, paper-independent algebraic geometry prerequisites formalized under standard Lean axioms
in `PaperLib/AlgebraicGeometry/LinearSystem/`:

- `PaperLib.AlgebraicGeometry.LinearSystem.Basic`: projective linear systems of homogeneous
  polynomials, hyperplane-multiple reducible linear systems, vanishing linear systems, projective
  intersection, and degree-1 / binary-form irreducibility lemmas.
- `PaperLib.AlgebraicGeometry.LinearSystem.SegreDimension`: transcendence degree and Krull
  dimension of the Segre subalgebra, Segre cone intersection for linear forms, and simultaneous
  hyperplane avoidance for families of homogeneous ideals.
- `PaperLib.AlgebraicGeometry.LinearSystem.SubfieldLuroth`: multivariate Lüroth theorem for
  transcendence-degree-1 subfields of rational function fields over arbitrary infinite fields, plus
  Noether's specialization irreducibility theorem for pencils.
- `PaperLib.AlgebraicGeometry.LinearSystem.PencilLuroth`: Lüroth composite-pencil factorization
  over algebraically closed fields (`MvPolynomial.pencil_luroth_factorization`), including
  finiteness of reducible fibers for composite-free homogeneous pencils.
- `PaperLib.AlgebraicGeometry.LinearSystem.BertiniTheorem`: Bertini's theorem for linear
  systems of hypersurfaces over algebraically closed fields (`exists_irreducible_rep_mem_subspace_of_choose_lt_finrank`).
