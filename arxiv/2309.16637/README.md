# The $p$-Adic Valuation Trees for Quadratic Polynomials for Odd Primes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Two minor statement discrepancies in `main.tex` (`arXiv:2309.16637v1`) were identified during formalization and resolved with compiling Lean counterexamples and amended theorems.

### 1. Necessity Condition for Valuation-$k$ Dot Trees (Section 3, Corollary 3.3, lines 304–306)

- **Source statement (`arXiv:2309.16637v1`, `main.tex`, lines 304–306)**:
  Corollary 3.3 states that for a prime $p$ and $f(n) = a n^2 + b n + c$, the corresponding $p$-adic valuation tree has a single valuation $k \ge 0$ *if and only if* there exists $k \in \mathbb{N}$ such that $p^k$ divides $a$, $b$, and $c$, while $p^{k+1}$ divides $a$ and $b$ but not $c$.
- **Note**:
  The sufficient direction holds (`corollary_3_3_sufficient`), but the necessity direction fails whenever $p^k$ divides all coefficients yet the reduced polynomial $a' n^2 + b' n + c'$ has no roots modulo $p$ with $p \nmid a'$. Specifically, take $p = 3$, $k = 0$, and $f(n) = n^2 + 1$ ($a = 1$, $b = 0$, $c = 1$). Since $-1$ is a quadratic nonresidue modulo $3$, $n^2 + 1 \not\equiv 0 \pmod{3}$ for every $n \in \mathbb{Z}$, so $v_3(f(n)) = 0$ identically and the tree is a single-node dot tree of valuation $0$; however, $3^1 \nmid a = 1$.
- **Counterexample & Amended Theorem (`Papers/arxiv_2309_16637/DivisibleLeading.lean`)**:
  - `corollary_3_3_counterexample` proves that $f(n) = n^2 + 1$ at $p = 3$ is a dot tree of valuation $0$ while no $k \in \mathbb{N}$ satisfies $3^k \mid 1, 0, 1$ and $3^{k+1} \mid 1$.
  - `corollary_3_3_repaired` proves the sharp equivalence for odd primes $p$: $f(n) = a n^2 + b n + c$ is a dot tree of valuation $k$ if and only if $p^k \mid a$, $p^k \mid b$, $p^k \mid c$, and $p^{k+1} \nmid f(r)$ for every $r \in \{0, 1, \dots, p - 1\}$.

### 2. Quotient Shift in the Translation Identity (Section 4, Lemma 4.3, lines 556–561)

- **Source statement (`arXiv:2309.16637v1`, `main.tex`, lines 556–561)**:
  Lemma 4.3 states that for an odd prime $p$, $f(n) \in \mathbb{Z}[n]$, $s \in \mathbb{Z}$, $g(n) = f(n - s)$, $m \in \mathbb{N}$, and $0 \le r < p^m$,
  $$v_p(f(p^m q + r)) = v_p(g(p^m q + (r + s \bmod p^m))).$$
- **Note**:
  Writing $r + s = \lfloor (r + s) / p^m \rfloor p^m + ((r + s) \bmod p^m)$, evaluating $g(n) = f(n - s)$ at $p^m q + ((r + s) \bmod p^m)$ yields $f(p^m(q - \lfloor (r + s) / p^m \rfloor) + r)$, which differs from $f(p^m q + r)$ whenever $r + s \ge p^m$ or $r + s < 0$. For example, taking $p = 3$, $f(n) = n + 8$, $s = 3$, $m = 1$, $r = 1$, and $q = 0$, we have $(r + s) \bmod 3 = 1$, $v_3(f(3 \cdot 0 + 1)) = v_3(9) = 2$, and $v_3(g(3 \cdot 0 + 1)) = v_3(f(-2)) = v_3(6) = 1$. The proof in `main.tex` (lines 562–564) and its application in Corollary 4.4 use the invariance of congruence-class terminality across all $q \in \mathbb{Z}$ rather than pointwise equality at a fixed $q$.
- **Counterexample & Amended Theorems (`Papers/arxiv_2309_16637/CoprimeLeading.lean`)**:
  - `lemma_4_3_counterexample` verifies the counterexample $p = 3$, $f(n) = n + 8$, $s = 3$, $m = 1$, $r = 1$, $q = 0$.
  - `lemma_4_3_shifted_quotient` proves the exact pointwise identity $v_p(f(p^m q + r)) = v_p(g(p^m(q + \lfloor (r + s) / p^m \rfloor) + ((r + s) \bmod p^m)))$.
  - `lemma_4_3_terminal_iff` proves the level-$m$ congruence-class terminality equivalence between $r \bmod p^m$ for $f$ and $(r + s) \bmod p^m$ for $g$.

## Source & Attribution

- **Title**: *The $p$-Adic Valuation Trees for Quadratic Polynomials for Odd Primes*
- **Author(s)**: Will Boultinghouse, Emily Hammett, Stephen Hu, Olena Kozhushkina, Rachel Snyder, Justin Trulen
- **Copyright**: Copyright © 2023 Will Boultinghouse, Emily Hammett, Stephen Hu, Olena Kozhushkina, Rachel Snyder, Justin Trulen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.16637 (`arXiv:2309.16637v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This repository formalizes every formalizable definition, lemma, proposition, theorem, corollary, and Appendix example from the compiled LaTeX source (`main.tex`, `arXiv:2309.16637v1`) in Lean 4, proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

| Module | Source correspondence (`arXiv:2309.16637v1`) | Main declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_16637/` | Umbrella export | Re-exports all paper modules under `Papers.arxiv_2309_16637` |
| `Papers/arxiv_2309_16637/ValuationTrees.lean` | Section 1 definitions; Lemma 2.2 (`Byrnes:Theorem2.6`); Lemma 2.3 (`Medine:Theorem2.1`) | `quadPoly`, `IsFiniteTree`, `IsInfiniteTree`, `IsDotTree`, `treeNumLevels`, `InfiniteBranch`, `infiniteBranchEquivRoot`, `isInfiniteTree_iff_nonempty_infiniteBranch`, `byrnes_theorem_2_6`, `medina_theorem_2_1` |
| `Papers/arxiv_2309_16637/PadicPreliminaries.lean` | Section 2: Lemma 2.1 (`lemma:Hensel`), Proposition 2.4 (`theorem:sqrtquadres`), Definition 2.5, Lemma 2.6 (`lemma:evenvalsqrt`), Lemma 2.7 (`lemma:sqrtZp`), Lemma 2.8, Proposition 2.9 (`proposition:fmodp`) | `hensels_lemma_padicInt`, `hensels_lemma_int_poly`, `IsQuadResMod`, `even_valuation_of_sq`, `mem_padicInt_of_sq_eq`, `isSquare_padicInt_iff_padic`, `legendreSym_euler_criterion`, `lemma_2_8_legendreSym`, `isSquare_intCast_padicInt_iff`, `eval_pow_mul_add_modEq` |
| `Papers/arxiv_2309_16637/DivisibleLeading.lean` | Section 3 ($p \mid a$): Lemma 3.1 (`proposition:dotTrees`), Proposition 3.2 (`Proprosition:InfiniteTree`), Corollary 3.3, Lemma 3.4 (`lemma:D0`), Proposition 3.5 (`Proposition:InfiniteTreeOne`), Corollary 3.6 | `lemma_3_1_dot_tree_iff`, `proposition_3_2_dot_tree_zero`, `corollary_3_3_sufficient`, `corollary_3_3_counterexample`, `corollary_3_3_repaired`, `lemma_3_4_discrim_val_zero`, `proposition_3_5_one_infinite_branch`, `corollary_3_6_level_structure` |
| `Papers/arxiv_2309_16637/CoprimeLeading.lean` | Section 4 ($p \nmid a$): Proposition 4.1 (`Theorem:FiniteTrees`), Remark 4.2, Lemma 4.3 (`lemma:translation`), Corollary 4.4 (`corollary:translation`), Corollary 4.5 | `proposition_4_1_part1`, `proposition_4_1_part2`, `proposition_4_1_part3`, `remark_4_2_infinite_tree_discrim`, `lemma_4_3_counterexample`, `lemma_4_3_shifted_quotient`, `lemma_4_3_terminal_iff`, `corollary_4_4_finite_tree_valuations`, `corollary_4_5_discrim_zero_levels` |
| `Papers/arxiv_2309_16637/Classification.lean` | Section 1 main theorems: Theorem 1.1 (`theorem:summary`), Theorem 1.2 (`theorem:FiniteTrees`), level-structure note, and Appendix Figures 1–5 | `quadPoly_eval_common_pow`, `padicValInt_quadPoly_common_pow`, `theorem_1_1_summary`, `theorem_1_2_finite_trees`, `theorem_1_2_level_node_structure`, `example_figure_1_finite_tree`, `example_figure_2_one_infinite_branch`, `example_figure_3_two_infinite_branches`, `example_figures_4_5_finite_tree_translation` |
| `## Formalization Notes` | Statement discrepancies & repairs | Documents Corollary 3.3 and Lemma 4.3 with compiling counterexamples and amended statements |
