# Three Fibonacci-Chain Aperiodic Algebras (`arXiv:2302.04044`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Daniele Corradetti, David Chester, Raymond Aschheim, and Klee Irwin,
*Three Fibonacci-Chain Aperiodic Algebras* (`arXiv:2302.04044`, 2023-02-08,
DOI [`10.2989/16073606.2023.2178984`](https://doi.org/10.2989/16073606.2023.2178984),
`Final-3.2-Aperiodic-Algebras.tex`).

Every module in `Papers.arxiv_2302_04044` compiles with zero `sorry`s under standard Lean
axioms. All sound definitions, algebraic laws, tables, Lie-algebra / Virasoro-extension results,
and non-unitality / non-simplicity theorems across Sections 2–6 are formalized faithfully. Three
source claims are formally negated under standard Lean axioms (`## Formalization Notes`): (1) the
Section 5–6 claim that the quasiaddition algebras and their consecutive-element truncation satisfy
the general Jordan identity (`IsCommJordan`) on linear combinations (only basis-generator instances
hold), (2) the Section 4 prose assertion that the integer-indexed Witt structure constants are
generally irrational Dirichlet integers, and (3) the dependent Section 6 conclusion that the
truncated algebra falls into Svinolupov's theorem's hypothesis (`[Sv93, Thm. 1.1]`), which is
omitted because the truncated algebra fails `IsCommJordan`.

## Source & Attribution

- **Title**: *Three Fibonacci-Chain Aperiodic Algebras*
- **Authors / Creators**: Daniele Corradetti, David Chester, Raymond Aschheim, and Klee Irwin
- **Source**: [`arXiv:2302.04044v1`](https://arxiv.org/abs/2302.04044) (submitted 2023-02-08),
  DOI [`10.2989/16073606.2023.2178984`](https://doi.org/10.2989/16073606.2023.2178984)
- **Copyright**: Copyright © 2023 the author(s), retained under the source license
- **License**: Creative Commons Attribution 4.0 International (**CC BY 4.0**),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode);
  provided as-is without warranties—see Section 5 of the CC BY 4.0 legal code)
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2302_04044/`,
  `Papers/arxiv_2302_04044/*.lean`, `README.md`, and `formalization.yaml`) is an AI-generated
  adaptation translating the mathematical definitions, claims, and tables of the source paper into
  Lean 4 using `Mathlib` and supporting `PaperLib` modules; verified statement discrepancies and
  repairs are recorded below under `## Formalization Notes`.
- **Non-Endorsement**: No endorsement by the original authors or publisher is implied.

## Formalization Notes

1. **Table 2 quasiaddition entries (`Final-3.2-Aperiodic-Algebras.tex:342,350`, , `arXiv:2302.04044`):**
   At $x = -1 - 2\tau, y = 2 + 3\tau$ (line 342), the table prints $-6 - 11\tau$, whereas
   $(-1 - 2\tau) \vdash (2 + 3\tau) = -6 - 10\tau$; at $x = 2 + 2\tau, y = -1 - 3\tau$ (line 350),
   the table prints $7 + 11\tau$, whereas $(2 + 2\tau) \vdash (-1 - 3\tau) = 7 + 10\tau$.
   Counterexamples: `Papers.arxiv_2302_04044.dirichletQuasiAdd_table2_erratum1_ne`,
   `Papers.arxiv_2302_04044.dirichletQuasiAdd_table2_erratum2_ne`. Repaired statements:
   `Papers.arxiv_2302_04044.dirichletQuasiAdd_table2_erratum1`,
   `Papers.arxiv_2302_04044.dirichletQuasiAdd_table2_erratum2`, and the corrected 49-entry table
   `Papers.arxiv_2302_04044.dirichletQuasiAdd_table2` (`Papers/arxiv_2302_04044/FibonacciChain.lean`).
2. **Ambient ring for quasiaddition (`Final-3.2-Aperiodic-Algebras.tex:308,319`, `arXiv:2302.04044`):**
   Lines 308 and 319 state $n, m, p \in \mathbb{Z}[\sqrt{5}]$, which is not closed under $\vdash$
   since $1 \vdash 0 = \tau^2 = (3 + \sqrt{5})/2 \notin \mathbb{Z}[\sqrt{5}]$
   (`Papers.arxiv_2302_04044.not_mem_zsqrtd5_realQuasiAdd_one_zero`). All identities `(2.7)`–
   `(2.11)` and convex closure hold on the intended Dirichlet ring $\mathbb{Z}[\tau]$
   (`Papers.arxiv_2302_04044.DirichletInt` / `Papers.arxiv_2302_04044.dirichletQuasiAdd`).
3. **Omitted `*` superscript in Eq. `(2.5)` (`Final-3.2-Aperiodic-Algebras.tex:291-296`, `arXiv:2302.04044`):**
   Eq. `(2.5)` prints $-1 + \alpha + \beta < n \le \alpha + \beta$ instead of $n^*$; for
   $\alpha = 1, \beta = 0$, $1 + \tau \in \mathcal{F}_{1,0}$ has $(1 + \tau)^* \in (0, 1]$ while
   $1 + \tau \notin (0, 1]$ (`Papers.arxiv_2302_04044.one_add_dirichletTau_mem_fibModelSet_and_notMem_Ioc`).
   Repaired statements: `Papers.arxiv_2302_04044.fibChi_dirichletStar_eq_one_iff` and
   `Papers.arxiv_2302_04044.fibModelSet_Ioc_eq_range_fibExplicit`.
4. **Omitted `*` superscripts in Eq. `\eqref{eq:convexF}` (`Final-3.2-Aperiodic-Algebras.tex:326`, `arXiv:2302.04044`):**
   Eq. `(2.12)` prints $(1 - \tau)^2 n - (1 - \tau) m$ instead of $(1 - \tau)^2 n^* - (1 - \tau) m^*$.
   Counterexample: `Papers.arxiv_2302_04044.dirichletToReal_dirichletStar_quasiAdd_ne_unstarred`;
   repaired identities: `Papers.arxiv_2302_04044.dirichletStar_dirichletQuasiAdd`,
   `Papers.arxiv_2302_04044.dirichletToReal_dirichletStar_dirichletQuasiAdd_convex`, and
   `Papers.arxiv_2302_04044.dirichletQuasiAdd_mem_fibModelSet`.
5. **Sign in nested commutator expansion (`Final-3.2-Aperiodic-Algebras.tex:423`, `arXiv:2302.04044`):**
   Line 423 prints $(x + y + z)$ instead of $(x + y - z)$ in $[L_z, [L_x, L_y]]$.
   Counterexample: `Papers.arxiv_2302_04044.bracket_gen_jacobi_term_ne_add`; repaired Jacobi proof:
   `Papers.arxiv_2302_04044.quasicrystalLie_jacobi` (`Papers/arxiv_2302_04044/QuasicrystalLie.lean`).
6. **Integrality of Witt structure constants (`Final-3.2-Aperiodic-Algebras.tex:538-540`, `arXiv:2302.04044`):**
   The prose claim that the structure constants of $\mathfrak{W}(\mathcal{F}_{\alpha,\beta})$ are
   generally irrational Dirichlet integers does not hold for the integer-indexed bracket `(4.2)`:
   $[L_n, L_m]$ has integer coordinates (`0` or `n - m`), and the basis map
   `Papers.arxiv_2302_04044.quasicrystalLieLinearEquivAperiodicWitt` does not preserve the `(3.2)`
   vs `(4.2)` brackets (`Papers.arxiv_2302_04044.exists_int_and_not_irrational_toFinsupp_witt_bracket_gen`,
   `Papers.arxiv_2302_04044.not_map_lie_quasicrystalLieLinearEquivAperiodicWitt`); verified bracket
   and tables: `Papers.arxiv_2302_04044.AperiodicWitt.bracket_gen`,
   `Papers.arxiv_2302_04044.aperiodicWitt_zero_zero_table4`, and
   `Papers.arxiv_2302_04044.aperiodicWitt_one_zero_table5` (`Papers/arxiv_2302_04044/AperiodicWitt.lean`).
7. **Central-term signs in Tables 6 and 7 (`Final-3.2-Aperiodic-Algebras.tex:572-576,602-606`, , , `arXiv:2302.04044`):**
   Eq. `(4.3)` (line 559) yields central terms $-5C$, $-2C$, and $-\frac{1}{2}C$ at
   $(-4, 4)$, $(-3, 3)$, and $(-2, 2)$, whereas Tables 6 and 7 print $+5C$, $+2C$, and
   $+\frac{1}{2}C$. Counterexamples:
   `Papers.arxiv_2302_04044.AperiodicVirasoro.bracket_gen_neg_four_four_ne_pos`,
   `Papers.arxiv_2302_04044.AperiodicVirasoro.bracket_gen_neg_three_three_ne_pos`, and
   `Papers.arxiv_2302_04044.AperiodicVirasoro.bracket_gen_neg_two_two_ne_pos`; repaired bracket and
   tables: `Papers.arxiv_2302_04044.AperiodicVirasoro.bracket_gen_gen`,
   `Papers.arxiv_2302_04044.aperVirasoro_zero_zero_table6`, and
   `Papers.arxiv_2302_04044.aperVirasoro_one_zero_table7` (`Papers/arxiv_2302_04044/AperiodicVirasoro.lean`).
8. **Jordan identity on linear combinations (`Final-3.2-Aperiodic-Algebras.tex:629-661,784-789`, `arXiv:2302.04044`):**
   Basis generators are idempotent and satisfy the Jordan identity against arbitrary elements
   (`Papers.arxiv_2302_04044.QuasicrystalJordan.gen_mul_gen_mul_sq`,
   `Papers.arxiv_2302_04044.ExplicitQuasicrystalJordan.gen_mul_gen_mul_sq`,
   `Papers.arxiv_2302_04044.TruncatedQuasicrystalJordan.gen_mul_gen_mul_sq`,
   `Papers.arxiv_2302_04044.StrictTruncatedQuasicrystalJordan.gen_mul_gen_mul_sq`). However,
   `IsCommJordan` fails on linear combinations over $\mathbb{R}$ for $\mathfrak{J}(\mathcal{F})$
   and $\mathfrak{J}(\mathcal{F}_{\alpha,\beta})$ (e.g., at $a = L_0 + L_1$, $b = L_2$) as well as
   for consecutive integer truncations under both truncation conventions: coordinate-projection
   truncation (`TruncatedQuasicrystalJordan` on `[-1, 1]` at $a = L_0 + L_1$, $b = L_0$) and
   all-or-nothing truncation (`StrictTruncatedQuasicrystalJordan`, setting $L_x \circ L_y = 0$ if
   either $x \vdash y$ or $y \vdash x$ falls outside `[lo, hi]`, on `[-1, 2]` at $a = L_0 + L_1$,
   $b = L_0$ and on `[-4, 4]` at $a = L_{-3} + L_{-2}$, $b = L_{-3}$). Disproved under standard
   Lean axioms by
   `Papers.arxiv_2302_04044.not_isCommJordan_explicitQuasicrystalJordan_one_zero`,
   `Papers.arxiv_2302_04044.not_isCommJordan_explicitQuasicrystalJordan_zero_zero`,
   `Papers.arxiv_2302_04044.not_isCommJordan_explicitQuasicrystalJordan_half_zero`,
   `Papers.arxiv_2302_04044.not_isCommJordan_quasicrystalJordan_Ioc_zero_one`,
   `Papers.arxiv_2302_04044.not_isCommJordan_truncatedQuasicrystalJordan`,
   `Papers.arxiv_2302_04044.not_forall_isCommJordan_truncatedQuasicrystalJordan`,
   `Papers.arxiv_2302_04044.not_isCommJordan_strictTruncatedQuasicrystalJordan_neg_one_two`,
   `Papers.arxiv_2302_04044.not_isCommJordan_strictTruncatedQuasicrystalJordan_neg_four_four`, and
   `Papers.arxiv_2302_04044.not_forall_isCommJordan_strictTruncatedQuasicrystalJordan`, with
   standing-hypothesis non-vacuity witnesses
   `Papers.arxiv_2302_04044.quasicrystalJordan_nonvacuity`,
   `Papers.arxiv_2302_04044.truncatedQuasicrystalJordan_nonvacuity`, and
   `Papers.arxiv_2302_04044.strictTruncatedQuasicrystalJordan_nonvacuity`
   (`Papers/arxiv_2302_04044/QuasicrystalJordanTruncation.lean`).
   Downstream results not formalized (depend on the Section 6 Jordan identity claim,
   `Papers.arxiv_2302_04044.not_isCommJordan_truncatedQuasicrystalJordan` and
   `Papers.arxiv_2302_04044.not_isCommJordan_strictTruncatedQuasicrystalJordan_neg_one_two`): the
   Section 6 conclusion (`Final-3.2-Aperiodic-Algebras.tex:788-790`, `arXiv:2302.04044`) that the
   consecutive-element finite-dimensional truncation falls into Svinolupov's theorem's hypothesis
   (`[Sv93, Thm. 1.1]`) for generalized symmetries of the multifield KdV system `(6.1)` is omitted
   because the truncated algebra does not satisfy `IsCommJordan`. (Section 1 is introductory
   literature background, and the closing remark in `Final-3.2-Aperiodic-Algebras.tex:790` is an
   unproved heuristic physics expectation.)
9. **Sign of integer part $n'$ (`Final-3.2-Aperiodic-Algebras.tex:688`, `arXiv:2302.04044`):**
   Line 668 defines $\mathcal{F}(n) = n' + \tau n$ (so $n' = \mathcal{F}(n) - \tau n$), whereas
   line 688 writes $n' = \tau n - \mathcal{F}(n)$. Counterexample:
   `Papers.arxiv_2302_04044.goldenRatio_mul_zero_sub_fibExplicit_ne_re`; repaired formula and
   algebra isomorphism:
   `Papers.arxiv_2302_04044.dirichletToReal_fibExplicit_sub_goldenRatio_mul` and
   `Papers.arxiv_2302_04044.quasicrystalJordanEquivExplicit_map_mul`.
10. **Non-closure of $\mathfrak{k} = \{L_0 \circ x\}$ as an ideal (`Final-3.2-Aperiodic-Algebras.tex:759-762`, `arXiv:2302.04044`):**
    While $L_1 \notin \mathfrak{k}$ holds (`Papers.arxiv_2302_04044.gen_one_notMem_zeroMulRange`),
    $\mathfrak{k}$ is not closed under multiplication by $L_1$
    (`Papers.arxiv_2302_04044.zeroMulRange_not_ideal_closed`). Non-simplicity is proved using the
    proper nonzero two-sided augmentation ideal `Papers.arxiv_2302_04044.augmentationIdeal`
    (`Papers.arxiv_2302_04044.bot_lt_augmentationIdeal`,
    `Papers.arxiv_2302_04044.augmentationIdeal_lt_top`,
    `Papers.arxiv_2302_04044.not_isSimpleOrder_twoSidedIdeal_explicitQuasicrystalJordan`,
    `Papers.arxiv_2302_04044.not_isSimpleOrder_twoSidedIdeal_quasicrystalJordan_Ioc_zero_one`).

## Module Overview

- [`Papers/arxiv_2302_04044/`](Papers/arxiv_2302_04044/) — root module re-exporting all modules.
- [`Papers/arxiv_2302_04044/Defs.lean`](Papers/arxiv_2302_04044/Defs.lean) — shared carriers and `PaperLib` recalls.
- [`Papers/arxiv_2302_04044/FibonacciChain.lean`](Papers/arxiv_2302_04044/FibonacciChain.lean) — Section 2: substitution chain,
  Dirichlet ring, model sets, parametrization, Tables 1–2, and quasiaddition.
- [`Papers/arxiv_2302_04044/QuasicrystalLie.lean`](Papers/arxiv_2302_04044/QuasicrystalLie.lean) — Section 3 (Part 1):
  `QuasicrystalLie`, Jacobi identity on `[a, b]` / `(a, b]` (`ab ≥ 0`), and Table 3.
- [`Papers/arxiv_2302_04044/QuasicrystalLieIdeals.lean`](Papers/arxiv_2302_04044/QuasicrystalLieIdeals.lean) — Section 3
  (Part 2): origin defect tile, `x = 1/2` reflection symmetry, real-line ordering around `0`,
  abelian subwindows, `subwindowIncl`, `subwindowIdeal`, and non-semisimplicity.
- [`Papers/arxiv_2302_04044/AperiodicWitt.lean`](Papers/arxiv_2302_04044/AperiodicWitt.lean) — Section 4: `AperiodicWitt`,
  Jacobi condition, palindrome counterexample, center separation, non-isomorphism, Tables 4–5.
- [`Papers/arxiv_2302_04044/AperiodicVirasoro.lean`](Papers/arxiv_2302_04044/AperiodicVirasoro.lean) — Section 4.1:
  `AperiodicVirasoro`, `aperVirasoroTwoCocycle`, `H²` non-triviality, Tables 6–7, sign notes.
- [`Papers/arxiv_2302_04044/QuasicrystalJordan.lean`](Papers/arxiv_2302_04044/QuasicrystalJordan.lean) — Sections 5.1–5.2:
  `QuasicrystalJordan`, `ExplicitQuasicrystalJordan`, algebra isomorphism, and Table 8.
- [`Papers/arxiv_2302_04044/QuasicrystalJordanIdeals.lean`](Papers/arxiv_2302_04044/QuasicrystalJordanIdeals.lean) —
  Section 5.3: non-unitality, `augmentationIdeal`, non-simplicity, `n'` sign, and `{L_0 ∘ x}`.
- [`Papers/arxiv_2302_04044/QuasicrystalJordanTruncation.lean`](Papers/arxiv_2302_04044/QuasicrystalJordanTruncation.lean) —
  Sections 5–6: `IsCommJordan` disproofs, `TruncatedQuasicrystalJordan`,
  `StrictTruncatedQuasicrystalJordan`, and non-vacuity witnesses.

## Paper-to-Lean Correspondence

| Paper Item | Compiled TeX Ref | Main Lean Declaration(s) | Module |
| :--- | :--- | :--- | :--- |
| Substitution chain $S_k$ & golden ratio limit | Sec. 2.1, Eq. `\eqref{eq: sequenza Fib AB}` | `FibSymbol`, `fibChain`, `countA_fibChain`, `length_fibChain`, `tendsto_countA_div_countB_fibChain` | `FibonacciChain` |
| Dirichlet ring $\mathbb{Z}[\tau]$ & star map | Sec. 2.2, Eq. `\eqref{eq:starmap}` | `DirichletInt`, `dirichletTau`, `dirichletToReal`, `dirichletStar`, `exists_mem_dirichletStar_Ioo` | `FibonacciChain` |
| Cut-and-project model set & indicator | Sec. 2.2, Eq. `\eqref{eq:Model set definition}`, Eq. (2.5) | `fibModelSet`, `fibChi`, `fibChi_dirichletStar_eq_one_iff`, `one_add_dirichletTau_mem_fibModelSet_and_notMem_Ioc` | `FibonacciChain` |
| Explicit formula $\mathcal{F}_{\alpha,\beta}$ & Table 1 | Sec. 2.2, Eq. `\eqref{eq:Explicit Fab}`, Tab. `\ref{tab:Elements-of-the}` | `fibExplicit`, `fibModelSet_Ioc_eq_range_fibExplicit`, `fibExplicitEquiv`, `fibExplicit_half_zero_neg`, `fibExplicit_{one,half,zero}_zero_table1` | `FibonacciChain` |
| Quasiaddition & algebraic laws | Sec. 2.3, Eqs. (2.6)–(2.11) | `dirichletQuasiAdd`, `realQuasiAdd`, `dirichletQuasiAdd_not_{comm,assoc}`, `dirichletQuasiAdd_flexible`, `dirichletQuasiAdd_{self,left_self_left,add_right,add_swap,sub_swap}` | `FibonacciChain` |
| Star-convexity & Table 2 | Sec. 2.3, Eq. `\eqref{eq:convexF}`, Tab. `\ref{tab:Quasiaddition-of-}` | `dirichletStar_dirichletQuasiAdd`, `dirichletQuasiAdd_mem_fibModelSet`, `dirichletQuasiAdd_table2`, `not_mem_zsqrtd5_realQuasiAdd_one_zero` | `FibonacciChain` |
| Quasicrystal Lie algebra & Table 3 | Sec. 3, Eq. `\eqref{eq:Twarock QCLieAlgebra}`, Tab. `\ref{tab:CommL(F(O))TwPat}` | `QuasicrystalLie`, `quasicrystalLieBracket`, `quasicrystalLie_jacobi`, `QuasicrystalLie.instLieAlgebra`, `quasicrystalLie_table3`, `bracket_gen_jacobi_term_ne_add` | `QuasicrystalLie` |
| Defect tile, reflection symmetry, subwindow ideals & non-semisimplicity | Sec. 3, lines 367–371, 438–446 | `defect_chain_origin_tile_length`, `one_sub_mem_fibModelSet_Icc_zero_one_iff`, `fibExplicit_one_zero_strictMono_real`, `isLieAbelian_quasicrystalLie_Icc_one_of_half_le`, `subwindowIncl`, `subwindowIdeal`, `not_isSemisimple_quasicrystalLie_{Icc,Ioc}` | `QuasicrystalLieIdeals` |
| Aperiodic Witt algebra & Tables 4–5 | Sec. 4, Eq. `\eqref{eq:aperWitt}`, Tabs. 4–5 | `AperiodicWitt`, `aperiodicWitt_jacobi`, `not_jacobi_aperiodicWitt_half_zero`, `not_nonempty_lieEquiv_zero_one`, `aperiodicWitt_{zero,one}_zero_table{4,5}`, `exists_int_and_not_irrational_toFinsupp_witt_bracket_gen` | `AperiodicWitt` |
| Virasoro extension & Tables 6–7 | Sec. 4.1, Eq. (4.3), Tabs. 6–7 | `aperVirasoroTwoCocycle`, `AperiodicVirasoro`, `aperVirasoro_proj_isCentralExtension`, `aperVirasoroTwoCocycle_notMem_twoCoboundary`, `aperVirasoro_{zero,one}_zero_table{6,7}`, `AperiodicVirasoro.bracket_gen_neg_*_ne_pos` | `AperiodicVirasoro` |
| Quasiaddition algebras & Table 8 | Sec. 5.1–5.2, Eqs. (5.1)–(5.14), Tab. `\ref{tab:Mult-table-F10-1}` | `QuasicrystalJordan`, `ExplicitQuasicrystalJordan`, `quasicrystalJordanEquivExplicit`, `QuasicrystalJordan.gen_mul_gen_mul_sq`, `explicitQuasicrystalJordan_one_zero_table8` | `QuasicrystalJordan` |
| Non-unitality, augmentation ideal & non-simplicity | Sec. 5.3, lines 688, 737–762 | `not_exists_isLeftIdentity_*`, `explicitAugmentation`, `augmentationIdeal`, `not_isSimpleOrder_twoSidedIdeal_*`, `goldenRatio_mul_zero_sub_fibExplicit_ne_re`, `zeroMulRange_not_ideal_closed` | `QuasicrystalJordanIdeals` |
| Disproof of `IsCommJordan` & Sec. 6 truncations | Sec. 5–6, lines 648–661, 784–789 | `not_isCommJordan_*`, `TruncatedQuasicrystalJordan`, `StrictTruncatedQuasicrystalJordan`, `*.instModuleFinite`, `*.gen_mul_gen_mul_sq`, `not_isCommJordan_truncatedQuasicrystalJordan`, `not_isCommJordan_strictTruncatedQuasicrystalJordan_*`, `quasicrystalJordan_nonvacuity`, `truncatedQuasicrystalJordan_nonvacuity`, `strictTruncatedQuasicrystalJordan_nonvacuity` | `QuasicrystalJordanTruncation` |

## Build & Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2302_04044'
```
