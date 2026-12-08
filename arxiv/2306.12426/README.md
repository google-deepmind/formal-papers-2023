# On Traczyk's BCK-Sequences (`arXiv:2306.12426`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Denis Zelent, *On Traczyk's BCK-sequences*, answering both of
T. Traczyk's open problems on BCK-sequences and the varieties $\mathbf{V}_n$ of
$n$-commutative subtractive BCK-algebras in the negative.

## Source & Attribution

- **Title**: *On Traczyk's BCK-sequences*
- **Author(s)**: Denis Zelent
- **Copyright**: Copyright © 2023 Denis Zelent (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12426 (`arXiv:2306.12426v1`); DOI: https://doi.org/10.2478/aupcsm-2022-0004; Annales Universitatis Paedagogicae Cracoviensis. Studia Mathematica, vol.21, no.1, 2022, pp.43-49
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, tables, diagrams, lemmas, and theorems of
`main.tex` under standard Lean axioms with zero `sorry`s,
extending the canonical `SubtractiveBCKAlgebra` framework in
`PaperLib.Logic.QuantumAlgebra.SubtractiveBCK`:

- **General subtractive BCK-sequence and variety theory**
  (`Papers.arxiv_2306_12426.Prerequisites.Logic.QuantumAlgebra.SubtractiveBCKSequences`):
  Imai--Iséki axiom constructor (`SubtractiveBCKAlgebra.ofImaiIseki`), bundled BCK-algebra
  isomorphisms (`BCKEquiv`), top-element adjunction (`SubtractiveBCKAlgebra.WithTop`) and
  iterated top extensions (`WithTop.iterate`, `WithTop.iterateHom`, `WithTop.card_iterate`),
  iterated and coupled BCK-sequences (`bckSeq`, `bckSeqX`, `bckSeqY`), universal four-term
  alternating chains (8)–(9) (`bckSeqX_four_chain`, `bckSeqY_four_chain`), prolongation
  predicates (`CanProlongStep4`, `CanProlong`), Traczyk's varieties $\mathbf{V}_n$
  (`IsNCommutative`, `IsStrictlyNCommutative`), characterization $\mathbf{V}_1$
  (`isNCommutative_one_iff_isCommutative`), Dudek's positive prolongation theorems for commutative
  and linearly ordered subtractive BCK-algebras (`canProlong_of_isCommutative`,
  `canProlong_of_linearOrder`), and a nontrivial witness on `Bool`.
- **Question 1 — Non-prolongability of BCK-sequences (Theorem 1)**:
  construction and verification of the two non-isomorphic $6$-element subtractive BCK-algebras
  `Table1Carrier` (Table 1) and `Table2Carrier` (Table 2), maximal-element checks, exact
  coupled BCK-sequences and step-4 non-prolongability (`not_canProlongStep4_four_five`,
  `not_canProlongStep4_three_five`), non-isomorphism across all iterated top extensions
  `WithTop.iterate` via `HasAtMostOneIncompPair` (`not_bckEquiv_iterate_table1_table2`), and
  Theorem 1 (`Papers.arxiv_2306_12426.exists_two_nonisomorphic_not_canProlong`) for all
  $n \ge 6$.
- **Question 2 — Non-characterization of $\mathbf{V}_m$ by $x_m = y_m$ (Lemmas 1–2, Theorem 2)**:
  linearly ordered BCK-algebras $X_n$ (`LinearBCK`, Lemma 1 `\label{L-1}`), formal counterexample
  to the unsplit piecewise branch at line 268 (`literalExtMul_fails_axiom1`), repaired
  $(n + 1)$-element BCK-algebras $X'_n$ (`ExtBCK`, Lemma 2 `\label{BCK-Vn}`) matching Tables 3–4
  and the Hasse diagram (`ExtBCK.le_iff`, `ExtBCK.isMax_pred_last`, `ExtBCK.isMax_last`,
  `ExtBCK.incomp_pred_last_last`), strict $(n - 2)$-commutativity (`ExtBCK.isStrictlyNCommutative`),
  coupled sequence separation $x_{n-2} = 1 \ne n - 3 = y_{n-2}$ (`ExtBCK.bckSeqX_ne_bckSeqY`),
  and Theorem 2 (`Papers.arxiv_2306_12426.variety_not_determined_by_bckSeq_eq`) for all
  $m \ge 3$.

## Module Structure

| Source section / result | Lean module | Key declarations |
| :--- | :--- | :--- |
| Preliminaries, equations (6)–(9), Dudek's remarks | `Papers/arxiv_2306_12426/Prerequisites/Logic/QuantumAlgebra/SubtractiveBCKSequences.lean` | `BCKEquiv`, `SubtractiveBCKAlgebra.WithTop`, `bckSeq`, `bckSeqX`, `bckSeqY`, `bckSeqX_four_chain`, `bckSeqY_four_chain`, `CanProlong`, `IsNCommutative`, `canProlong_of_isCommutative`, `canProlong_of_linearOrder` |
| Carrier definitions and operations | `Papers/arxiv_2306_12426/Defs.lean` | `Table1Carrier`, `Table2Carrier`, `HasAtMostOneIncompPair`, `LinearBCK`, `literalExtMul`, `ExtBCK` |
| Tables 1–2, Theorem 1 (`main.tex:145-221`) | `Papers/arxiv_2306_12426/Prolongation.lean` | `Table1Carrier.not_canProlongStep4_four_five`, `Table2Carrier.not_canProlongStep4_three_five`, `not_bckEquiv_iterate_table1_table2`, `exists_two_nonisomorphic_not_canProlong` |
| Lemma 1, Lemma 2, Tables 3–4, Hasse diagram (`main.tex:224-372`) | `Papers/arxiv_2306_12426/ExtAlgebra.lean` | `LinearBCK.instSubtractiveBCKAlgebra`, `literalExtMul_fails_axiom1`, `ExtBCK.instSubtractiveBCKAlgebra`, `ExtBCK.le_iff`, `ExtBCK.isMax_pred_last`, `ExtBCK.isMax_last`, `extBCK_five_eq_table1`, `extBCK_six_table4` |
| Theorem 2 (`main.tex:378-387`) | `Papers/arxiv_2306_12426/Varieties.lean` | `ExtBCK.isNCommutative`, `ExtBCK.isStrictlyNCommutative`, `ExtBCK.bckSeqX_ne_bckSeqY`, `variety_not_determined_by_bckSeq_eq` |
| Root re-export umbrella | `Papers/arxiv_2306_12426/` | Re-exports `Defs`, `Prolongation`, `ExtAlgebra`, and `Varieties` |

## Formalization Notes

1. **Piecewise branch $n \cdot (n - 1) = 1$ in Lemma 2 (`\label{BCK-Vn}`, `main.tex:265-271`, `arXiv:2306.12426`)**:
   Line 268 prints $n \cdot y = n - y - 1$ for all $y \in X_n - \{0\}$. Taking $y = n - 1$ gives
   $n \cdot (n - 1) = n - (n - 1) - 1 = 0$, which violates BCK axiom (1) at
   $(x, y, z) = (n, 1, n - 1)$ for every $n \ge 4$:
   $$((n \cdot 1) \cdot ((n - 1) \cdot 1)) \cdot (n \cdot (n - 1)) = ((n - 2) \cdot (n - 3)) \cdot 0 = 1 \cdot 0 = 1 \neq 0,$$
   proved formally in `Papers.arxiv_2306_12426.literalExtMul_fails_axiom1`. By contrast,
   Table 3 ($n = 5$, line 313: $5 \cdot 4 = 1$), Table 4 ($n = 6$, line 329: $6 \cdot 5 = 1$),
   the Hasse diagram (lines 283–291, where $n - 1$ and $n$ are incomparable maximal elements),
   the proof of Lemma 2 (line 358), and the proof of Theorem 2 (line 386, using
   $n \cdot (n - 1) = 1$) all use $n \cdot (n - 1) = 1$. Splitting out $n \cdot (n - 1) = 1$ and
   $n \cdot y = n - y - 1$ for $1 \le y \le n - 2$ yields `Papers.arxiv_2306_12426.ExtBCK.instSubtractiveBCKAlgebra`
   for all $n \ge 3$ and establishes Theorem 2 (`Papers.arxiv_2306_12426.variety_not_determined_by_bckSeq_eq`).
2. **Chain index labeling in the proof of Theorem 1 (`main.tex:198,208`, `arXiv:2306.12426`)**:
   In Table 1 with $(x_0, y_0) = (4, 5)$, $x_0 = 4, x_1 = 3, x_2 = 2, x_k = 1$ ($k \ge 3$) and
   $y_0 = 5, y_k = 2$ ($k \ge 1$), so $x_4 \cdot y_3 = 1 \cdot 2 = 0$ ($x_4 \le y_3$, chain (8)
   prolongs, `Papers.arxiv_2306_12426.Table1Carrier.le_bckSeqX_four_bckSeqY_three`) while
   $y_4 \cdot x_3 = 2 \cdot 1 = 1 \neq 0$ ($y_4 \nleq x_3$, chain (9) fails to prolong,
   `Papers.arxiv_2306_12426.Table1Carrier.not_le_bckSeqY_four_bckSeqX_three`). Symmetrically, in
   Table 2 with $(x_0, y_0) = (3, 5)$, $x_4 \cdot y_3 = 1 \cdot 0 = 1 \neq 0$ ($x_4 \nleq y_3$,
   chain (8) fails to prolong, `Papers.arxiv_2306_12426.Table2Carrier.not_le_bckSeqX_four_bckSeqY_three`)
   while $y_4 \cdot x_3 = 0 \cdot 1 = 0$ (chain (9) prolongs). In both algebras joint step-4
   prolongation fails (`not_canProlongStep4_four_five`, `not_canProlongStep4_three_five`), and
   Theorem 1 holds unconditionally.
3. **Intermediate proof-text remarks (`main.tex:249,384`, `arXiv:2306.12426`)**:
   At line 249 (Lemma 1 proof), for $t = x - y - 1 \ge 3$ and $z = y + 1$, $t * 1 = t - 2$
   (rather than $t - 3$), and $(t - 2) * (t - 1) = 0$ still holds because $t - 2 \le t - 1$.
   At line 384 (Theorem 2 proof), the subalgebra $X'_n \setminus \{n - 1\}$ is linearly ordered
   of order $n$ with $n \cdot (n - 2) = 1$, belonging to $\mathbf{V}_{n-3}$ for $n \ge 5$ rather
   than being isomorphic to $X_n$; our formalization establishes
   `Papers.arxiv_2306_12426.ExtBCK.isNCommutative` directly via coordinate formulas.
