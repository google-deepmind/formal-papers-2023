# On the matrix code of quadratic relationships for a Goppa code (`arXiv:2310.20497v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Rocco Mora, *"On the matrix code of quadratic relationships for a Goppa code"* (`arXiv:2310.20497v2`, Sections 2–5). All paper results and shared coding-theoretic infrastructure are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.

## Formalization Notes

- **Paper**: Rocco Mora, *On the matrix code of quadratic relationships for a Goppa code*, `arXiv:2310.20497v2` (https://arxiv.org/abs/2310.20497)

### 1. Section 4, Type 5 Structured Matrix Rank Bound (`main.tex`, line 781)

#### Source Statement
In Section 4 (`main.tex`, lines 749–781), **Type 5** matrices are constructed for any binary Goppa code $\mathscr{G}(\mathbf{x}, \Gamma)$ with a square-free Goppa polynomial $\Gamma(z) = \sum_{a=0}^r \gamma_a z^a \in \mathbb{F}_{2^m}[z]$ of degree $r$ satisfying $\Gamma(x_i) \ne 0$ for all support coordinates $x_i$, block indices $u, l \in \llbracket 0, m - 1 \rrbracket$ with $1 \le (u - l) \bmod m \le \lfloor \log_2 r \rfloor$, shift parameter $s = 2^{(u - l - 1) \bmod m} w$ ($w \in \llbracket 0, 2r - 2 \rrbracket$), nonempty row-index intervals $B_a \ne \emptyset$ for all $a \in \llbracket 0, r \rrbracket$, and coefficient splittings $\sum_{b \in B_a} \gamma_{c_{(a,b)}, b} = \gamma_a$. Line 781 states:

> Since $B_a$ must be nonempty for every $a \in \llbracket 0, r \rrbracket$ and $|\llbracket 0, r \rrbracket| = r + 1 > r$, at least two rows of $\mathbf{A}_{u,l}$ are nonzero and it can be verified that they cannot all be linearly dependent. This implies that $\mathrm{Rank}(\mathbf{A}) = 2\,\mathrm{Rank}(\mathbf{A}_{u,l}) \ge 4$.

#### Counterexample When $\Gamma(0) = 0$
Under Definition 2.4 (`main.tex`, lines 372–377) and the Type 5 assumptions (`main.tex`, lines 749–780), $\Gamma$ is required to be square-free of degree $r$ and nonvanishing on the support vector $\mathbf{x}$, which permits $\Gamma(0) = 0$ ($\gamma_0 = 0$) whenever $0$ is omitted from $\mathbf{x}$. When $\gamma_0 = 0$, the condition $\sum_{b \in B_0} \gamma_{c_{(0,b)}, b} = \gamma_0 = 0$ allows the entry placed for $a = 0$ to vanish.

Specifically, over $\mathbb{F}_{2^5}$ ($q = 2, m = 5$) with $r = 2$, $\Gamma(z) = z^2 + z$ (which is square-free since $\Gamma'(z) = 1$), and injective support $\mathbf{x}$ enumerating $\mathbb{F}_{2^5} \setminus \{0, 1\}$ of length $n = 30 > 27 = 3rm - 3$:
- Taking $u = 1$, $l = 0$ ($(u - l) \bmod 5 = 1 \le \lfloor \log_2 2 \rfloor = 1$) and $w = 1 \in \llbracket 0, 2 \rrbracket$ gives $s = 1$, with singleton intervals $B_0 = \{0\}$, $B_1 = \{1\}$, and $B_2 = \{1\}$.
- The unique valid Type 5 coefficient array has $c_{(0,0)} = 1$ ($\gamma_{1,0} = \gamma_0 = 0$), $c_{(1,1)} = 0$ ($\gamma_{0,1} = \gamma_1 = 1$), and $c_{(2,1)} = 1$ ($\gamma_{1,1} = \gamma_2 = 1$), giving
  \[
    \mathbf{A}_{1,0} = \begin{bmatrix} 0 & 0 \\ 1 & 1 \end{bmatrix}, \qquad \mathrm{Rank}(\mathbf{A}_{1,0}) = 1, \qquad \mathrm{Rank}(\mathbf{A}) = 2\,\mathrm{Rank}(\mathbf{A}_{1,0}) = 2 < 4.
  \]
This counterexample is formalized in `Papers.arxiv_2310_20497.type5Matrix_rank_two_counterexample_of_eval_zero` (`Papers/arxiv_2310_20497/TypeFiveMatrices.lean`).

#### Amended Statement
Adding the nonvanishing hypothesis $\Gamma(0) \ne 0$ (equivalently $\gamma_0 \ne 0$, which holds automatically whenever $\Gamma$ is irreducible of degree $r \ge 2$ as in Classic McEliece) restores the universal bound: for every finite field $E$ of characteristic $2$, every square-free $\Gamma \in E[z]$ of degree $r$ with $\Gamma(0) \ne 0$, every $u \ne l$ in $\mathrm{Fin}\,m$, every $s \in \mathbb{N}$, and every valid Type 5 coefficient splitting $\gamma$, one has $\mathrm{Rank}(\mathbf{A}_{u,l}) \ge 2$ and $\mathrm{Rank}(\mathbf{A}) = 2\,\mathrm{Rank}(\mathbf{A}_{u,l}) \ge 4$ (proved via the polynomial factorization obstruction $z^s \Gamma(z) = Q(z) P(z)^{2^d}$ when $\mathrm{Rank}(\mathbf{A}_{u,l}) \le 1$). This adjusted formulation is formalized in `Papers.arxiv_2310_20497.four_le_rank_type5Matrix_of_eval_zero_ne_zero` and applied to the sparse two-consecutive-row construction in `Papers.arxiv_2310_20497.exists_two_consecutive_rows_type5Matrix` (`Papers/arxiv_2310_20497/TypeFiveMatrices.lean`). Note that Examples 4.5 and 4.6 (`r = 6`, formalized in `type5_deg_six_shift_one_mem_and_rank_four` and `type5_deg_six_shift_two_mem_and_rank_four`) have exact rank $4$ unconditionally for all square-free degree-$6$ polynomials $\Gamma$, even when $\Gamma(0) = 0$.

### 2. Section 4, Example 4.6 Block-Index Convention
In Example 4.6 (`main.tex`), the text specifies $r = 6, u = 2, l = 0, s = 10$, whereas the displayed nonzero block is written as $\mathbf{A}_{3,1}$ with squared entries $\gamma_i^2$. The displayed matrix corresponds to the Frobenius-shifted block indices $u = 3, l = 1$ (where $2^l = 2$ and $(u - l) \bmod m = 2$), while $(u, l) = (2, 0)$ places the same pattern (with unsquared entries $\gamma_i$) in $\mathbf{A}_{2,0}$. The formalization (`type5_deg_six_shift_two_mem_and_rank_four` in `Papers/arxiv_2310_20497/TypeFiveMatrices.lean`) covers the general shift-$2$ family for $(u - l) \bmod m = 2$.

## Source & Attribution

- **Title**: *On the matrix code of quadratic relationships for a Goppa code*
- **Author(s)**: Rocco Mora
- **Copyright**: Copyright © 2023 Rocco Mora (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.20497 (`arXiv:2310.20497v2`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- **Verified scope**: Every compiled mathematical definition, proposition, lemma, theorem, remark, and example in Sections 2–5 of `main.tex` (`arXiv:2310.20497v2`) is formalized under standard Lean axioms, together with a concrete counterexample and adjusted formulation for the Type 5 rank lower bound in Section 4 (`## Formalization Notes`).
- **Heuristic assumption & empirical tables**: Algorithm 1's structural assumption (Assumption 5.1, `main.tex` lines 894–910) is formalized explicitly via the block-support predicate `IsAdjacentTwoBlock` / `IsAdjacentTwoBlockAt` and quantitative finite-pool sampling hypotheses for `alg1_iteration_success_card_ge` (Proposition 5.2). Experimental MAGMA challenge timings reported in Table 1 (`main.tex` lines 1065–1085) and heuristic observations in Sections 1 and 6 are outside mathematical theorem statements; all underlying algebraic parameters and recovery steps are demonstrated concretely on genuine binary Goppa codes (`GaloisField 2 3` and `GaloisField 2 5`).

## Module Map

| Module | Source Section | Contents |
|:--- |:--- |:--- |
| [Papers/arxiv_2310_20497/](Papers/arxiv_2310_20497/) | Root export | Re-exports all modules of `Papers.arxiv_2310_20497` |
| [CanonicalBasis.lean](Papers/arxiv_2310_20497/CanonicalBasis.lean) | Section 2 | GRS duality, Patterson squaring, Bardet–Mora–Tillich decomposition, scalar-extension commutation, congruence invariance, matrix-code dimension, MinRank predicates, block decomposition, canonical basis $\mathcal{A}$ |
| [GoppaRepresentation.lean](Papers/arxiv_2310_20497/GoppaRepresentation.lean) | Section 3 | `IsGoppaRepresentation`, Lagrange interpolation criterion, Proposition 3.3 (affine characterization of Möbius pairs), full-support invariance, normalized affine orbit ratio $q^{-m}$ |
| [StructuredMatrices.lean](Papers/arxiv_2310_20497/StructuredMatrices.lean) | Section 4 | Types 1–4 structured matrices in $\mathscr{C}_{\mathrm{mat}}(\mathcal{A})$, exact rank formulas, and linear dependency remarks (Remarks 4.2, 4.3, 4.4) |
| [TypeFiveMatrices.lean](Papers/arxiv_2310_20497/TypeFiveMatrices.lean) | Section 4 | Type 5 index intervals & matrices, membership in $\mathscr{C}_{\mathrm{mat}}(\mathcal{A})$, $\Gamma(0) = 0$ rank-2 counterexample and sharp $\Gamma(0) \ne 0$ rank-$\ge 4$ repair, sparse two-row rank-4 family, Examples 4.5 & 4.6 |
| [PfaffianVariety.lean](Papers/arxiv_2310_20497/PfaffianVariety.lean) | Section 4 | Pfaffian ideals $\mathcal{P}_2(\mathbf{M})$ and $\mathcal{P}_2^+(\mathbf{M})$, 4-parameter matrix family $\mathbf{A}(\lambda)$, Proposition 4.1 ($\dim \mathbf{V}(\mathcal{P}_2^+(\mathbf{M})) \ge 3$) |
| [GRSBasesRecovery.lean](Papers/arxiv_2310_20497/GRSBasesRecovery.lean) | Section 5 | Frobenius-ordered bases, cyclic shift stability (Lemma 5.3), kernel bounds (Lemmas 5.4 & 5.5), deterministic & finite-pool recovery (Proposition 5.2), shift alignment (Remark 5.6), Sidelnikov–Shestakov for $\mathbf{GRS}_2$, `[8, 2]_2` joint witness |

### Shared Coding-Theory Infrastructure

- `PaperLib/InformationTheory/Coding/SubfieldSubcode.lean`: Schur products, subfield subcodes, scalar extensions, Frobenius images, and Randriambololona's commutation lemmas.
- `PaperLib/InformationTheory/Coding/AlternantGoppa.lean`: alternant codes, classical Goppa codes, Patterson's squaring theorem, Bardet–Mora–Tillich dual decomposition, Möbius transformations, and finite-field Goppa witnesses.
- `PaperLib/InformationTheory/Coding/QuadraticRelationships.lean`: quadratic relationship codes $\mathscr{C}_{\mathrm{rel}}$, polar-form matrix codes $\mathscr{C}_{\mathrm{mat}}$, congruence invariance, dimension formulas, alternating Pfaffians, and Pfaffian ideals.
