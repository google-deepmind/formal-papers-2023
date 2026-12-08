# Combinatorial Results on Barcode Lattices (`arXiv:2312.08705`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Combinatorial results on barcode lattices* by Alex Bouquet and Andrés R. Vindas-Meléndez (`arXiv:2312.08705`), proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All line numbers below refer to `main.tex` (`arXiv:2312.08705`). Each item includes a compiling Lean 4 counterexample on genuine barcode carriers together with the sharp amended statement proved in the corresponding module.

1. **Section 2, Example of $\Phi_s(i_j)$ (line 274)**:
   - *Source statement*: For $s = 1_1 2_1 2_2 1_2 2_3 1_3 \in \mathbf{BL}(3^2)$, the text prints $\Phi_s(1_2) = 1$ and $\Phi_s(1_3) = 3$.
   - *Discrepancy*: By definition (line 273), $\Phi_s(i_j)$ counts entries before $i_j$ with label strictly greater than $i$. In $s = 1_1 2_1 2_2 1_2 2_3 1_3$, the two entries $2_1$ and $2_2$ precede $1_2$, so $\Phi_s(1_2) = 2$ (whereas the swapped word $s' = 1_1 2_1 1_2 2_2 2_3 1_3$ satisfies $\Phi_{s'}(1_2) = 1$ and $\Phi_{s'}(1_3) = 3$).
   - *Lean verification*: `Papers.arxiv_2312_08705.exampleThreeTwo_phi` and `Papers.arxiv_2312_08705.exampleThreeTwoAlt_phi` in [`Basic.lean`](Papers/arxiv_2312_08705/Basic.lean).

2. **Section 3, Proposition `\label{prop:mobius}` (lines 313–321)**:
   - *Source statement*: The piecewise formula for the Möbius function $\mu(s, t)$ of $\mathbf{BL}(\mathbf{m})$ evaluates to $(-1)^{|J|}$ if $t = s w_0(J)$ for some $J \subseteq S_M$, and $0$ otherwise.
   - *Discrepancy*: Two conditions from Björner's weak-order Möbius theorem are omitted: the order relation $s \le t$ in the weak Bruhat order, and the restriction of $J$ to subsets of simple reflections (adjacent transpositions) rather than arbitrary subsets $J \subseteq S_M$.
     - Without $s \le t$: in $\mathbf{BL}(2, 1)$, $s = 121$ and $t = 112$ satisfy $t = s w_0(\{s_1\})$ with $J = \{s_1\}$ simple, yet $s \not\le t$ and $\mu(s, t) = 0 \ne (-1)^1$.
     - Without restricting $J$ to simple reflections: in $\mathbf{BL}(2, 2, 2)$, $s = 121233$ and $t = 123213$ satisfy $s \le t$ and $t = s \cdot (2\,4)$ where $J = \{(2\,4)\} \subseteq S_6$ generates a subgroup of order $2$ with top element $(2\,4)$, yet $\mu(s, t) = 1 \ne (-1)^1$.
   - *Lean verification*: `Papers.arxiv_2312_08705.erratum_mobius_not_le_counterexample`, `Papers.arxiv_2312_08705.erratum_mobius_non_simple_counterexample`, and `Papers.arxiv_2312_08705.mu_barcode_eq_neg_one_pow` in [`MobiusAndDistributive.lean`](Papers/arxiv_2312_08705/MobiusAndDistributive.lean).

3. **Section 3, Distributive Corollary (lines 327–347)**:
   - *Source statement*: $\mathbf{BL}(\mathbf{m})$ for $\mathbf{m} = (m_1, \dots, m_n)$ is distributive if and only if $\#\{i \mid m_i \ge 2\} \le 2$.
   - *Discrepancy*: In the one-line notation of the generating permutation $\beta$ (lines 338–343), $n_1$ precedes $(n-1)_2, \dots, 1_2$, while $n_2, \dots, n_{m_n}$ appear immediately after $n_1$ and never participate in a $321$-pattern with $(n-1)_2, \dots, 1_2$. Thus a longest decreasing subsequence of $\beta$ has length $1 + \#\{i \in \{1, \dots, n - 1\} \mid m_i \ge 2\}$ (when positive), so $\mathbf{BL}(\mathbf{m})$ is distributive if and only if $\#\{i \in \{1, \dots, n - 1\} \mid m_i \ge 2\} \le 1$. In particular, $\mathbf{BL}(2, 2, 1)$ satisfies $\#\{i \mid m_i \ge 2\} = 2 \le 2$ yet fails distributivity.
   - *Lean verification*: `Papers.arxiv_2312_08705.erratum_distributive_counterexample` and `Papers.arxiv_2312_08705.isDistrib_barcode_iff` in [`MobiusAndDistributive.lean`](Papers/arxiv_2312_08705/MobiusAndDistributive.lean).

4. **Section 3, Theorem `\label{thm:join_irred}` (lines 353 and 434)**:
   - *Source statement*: The excluded vector count is written with $\bigl(\bigl(\prod_{j=i+1}^n m_j + 1\bigr) - 1\bigr)$, omitting parentheses around $(m_j + 1)$.
   - *Discrepancy*: Under the literal unparenthesized reading $\bigl(\prod_{j=i+1}^n m_j\bigr) + 1 - 1 = \prod_{j=i+1}^n m_j$, the formula evaluates at $\mathbf{m} = (2, 2, 2)$ to $27 - 7 - 8 = 12$, whereas $\mathbf{BL}(2, 2, 2)$ has $8$ join-irreducible elements. With $\prod_{j=i+1}^n (m_j + 1) - 1$ (matching the counting argument on line 432 and all 30 entries of Table 1), the formula evaluates to $27 - 7 - 12 = 8$.
   - *Lean verification*: `Papers.arxiv_2312_08705.joinIrred_two_two_two_erratum`, `Papers.arxiv_2312_08705.card_supIrred_barcode`, and `Papers.arxiv_2312_08705.joinIrred_table_check` in [`JoinIrreducibleAndLinearExt.lean`](Papers/arxiv_2312_08705/JoinIrreducibleAndLinearExt.lean).

5. **Section 5, Corollary of Theorem `\label{thm:max_chains}` (lines 722, 731, and 782)**:
   - *Source statement*: For $\mathbf{m} = (k^n)$, the number of maximal chains in $\mathbf{BL}(k^n)$ is printed as
     $$n!\left(\prod_{i=1}^{n-1}\left(\prod_{j=1}^{2k-2}(((2k-1)(n-i))+j)^{\min\{j,2k-1-j\}}\right)^i\right)^{-1}.$$
   - *Discrepancy*: Two shifts appear relative to Theorem `\label{thm:max_chains}` (line 714) and the specialized $k = 2$ formula (line 724):
     - The numerator is written $n!$ (and on line 731) instead of $|\lambda|! = \bigl(k(k - 1)\binom{n}{2}\bigr)!$.
     - Inside the hook-length product, the linear base is written $(2k - 1)(n - i) + j$ instead of $(2k - 1)(n - i - 1) + j$ (since $R_{n-1}(k - 1, k) = 1$ on line 780 yields $R_{n-1}(k - 1, k) + j = 1 + j$ at $i = n - 1$).
     At $n = 3, k = 2$ ($\mathbf{BL}(2, 2, 2)$), the printed formula evaluates to $6 / 22400$, whereas $\mathbf{BL}(2, 2, 2)$ has $9 = 720 / 80$ maximal chains, and the amended formula specializes at $k = 2$ to the exact expression $(n(n - 1))! \prod_{i=1}^{n-1} \frac{3^i (i!)}{(3i)!}$ on line 724.
   - *Lean verification*: `Papers.arxiv_2312_08705.erratum_maxChains_uniform_counterexample`, `Papers.arxiv_2312_08705.card_flag_barcode_uniformMult`, and `Papers.arxiv_2312_08705.cast_card_flag_barcode_uniformTwo` in [`MaxChains.lean`](Papers/arxiv_2312_08705/MaxChains.lean).

6. **Section 6, Non-nesting Proposition and Proof (lines 816 and 823)**:
   - *Source statement*: Line 816 states that non-nesting matchings on $[2n]$ form the interval $[1122\cdots nn, 12\cdots n12\cdots n] \subseteq \mathbf{BL}(\mathbf{m})$, and line 823 writes the inversion set of $12\cdots n12\cdots n$ as $\{(j_1, i_2) \mid j < i\}$.
   - *Discrepancy*: The ambient lattice is the uniform-multiplicity lattice $\mathbf{BL}(2^n)$ (rather than general $\mathbf{BL}(\mathbf{m})$), and the inversions of $12\cdots n12\cdots n$ are the pairs $(i_1, j_2)$ with $j < i$ (matching line 821, where $i_1$ appears before $j_2$ despite $j_2 < i_1$ in the block order).
   - *Lean verification*: `Papers.arxiv_2312_08705.isNonNesting_iff_mem_Iic` and `Papers.arxiv_2312_08705.card_Icc_bot_permMatchingMid_eq_catalan` in [`Matchings.lean`](Papers/arxiv_2312_08705/Matchings.lean).

## Source & Attribution

- **Title**: *Combinatorial Results on Barcode Lattices*
- **Author(s)**: Alex Bouquet, Andrés R. Vindas-Meléndez
- **Copyright**: Copyright © 2024 Alex Bouquet, Andrés R. Vindas-Meléndez (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08705 (`arXiv:2312.08705v1`); DOI: https://doi.org/10.1007/s11083-024-09670-0; Order (Rank #210)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled mathematical definitions, propositions, theorems, and corollaries in Sections 2–6 of `main.tex` are formalized inside `namespace Papers.arxiv_2312_08705` and exported by `Papers.arxiv_2312_08705` (`Papers/arxiv_2312_08705/`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms. Six minor typographical or boundary discrepancies in the source preprint are documented with compiling counterexamples and proved adjusted formulations in `## Formalization Notes`.

## Module Overview

| Module | Paper Section | Summary |
|:--- |:--- |:--- |
| [`PermWeak.lean`](Papers/arxiv_2312_08705/PermWeak.lean) | Sections 2–3 | Right weak Bruhat order inversions on `Equiv.Perm (Fin M)`, lexicographic block indexing, first-occurrence positions, and the top permutation `β`. |
| [`Basic.lean`](Papers/arxiv_2312_08705/Basic.lean) | Section 2; Prop. 3.1 | Combinatorial barcode carrier `BL(m) = Barcode m hm`, the `Φ`-vector and inversion count, cover relations, principal-ideal order isomorphism onto `[1, β]`, and lattice structure. |
| [`MobiusAndDistributive.lean`](Papers/arxiv_2312_08705/MobiusAndDistributive.lean) | Prop. 3.2; Cor. 3.3 | Björner's weak-order Möbius formula on `BL(m)` (repaired) and the sharp distributivity criterion `#{i < n - 1 \mid m_i \ge 2} \le 1` (repaired). |
| [`NewmanLattice.lean`](Papers/arxiv_2312_08705/NewmanLattice.lean) | Section 3 (background) | Multinomial Newman lattice `L(m)`, principal-ideal embedding `BL(m) ↪o L(m)`, and Bennett–Birkhoff's join-irreducible count. |
| [`JoinIrreducibleAndLinearExt.lean`](Papers/arxiv_2312_08705/JoinIrreducibleAndLinearExt.lean) | Thm. 3.4; Prop. 3.5 | Join-irreducible count in `BL(m)` (repaired), Table 1 verification, linear-extension realizations `L(P(m), ω)` and `L(Q(m), ω)`, and the Björner–Wachs `inv` vs. `maj` inequality. |
| [`RankGeneratingFunction.lean`](Papers/arxiv_2312_08705/RankGeneratingFunction.lean) | Section 4; Thm. 4.2 | Inversion-vector lattice `V(m)`, rank-preserving bijection `BL(m) ≃ V(m)`, and the `q`-binomial product formula for the rank-generating function of `BL(m)`. |
| [`MaxChains.lean`](Papers/arxiv_2312_08705/MaxChains.lean) | Section 5; Thm. 5.1; Cor. 5.2 | `213`- and `2143`-avoidance of `β`, maximal-chain enumeration via Stanley's reduced-word theorem and the hook-length formula, and formulas for `BL(k^n)` and `BL(2^n)` (repaired). |
| [`Matchings.lean`](Papers/arxiv_2312_08705/Matchings.lean) | Section 6; Props. 6.1, 6.3; Cors. 6.2, 6.4 | Bijection between `BL(2^n)` and perfect matchings on `Fin (2 * n)`, permutational (`1122`-avoiding) interval `[τ_n, ⊤]` of size `n!`, and non-nesting (`1221`-avoiding) interval `[⊥, τ_n]` of Catalan size `C_n`. |

## Reproducing Reusable Background Modules

General textbook prerequisites developed in `PaperLib/` for this formalization:

- `PaperLib.Combinatorics.CoxeterPoset.WeakMobius`: Björner's weak-order Möbius formula and maximal-chain bijection for Coxeter systems.
- `PaperLib.Combinatorics.Enumerative.QBinomialPartition`: Stanley's `q`-binomial partition generating function identity (`Enumerative Combinatorics`, Vol. 1, Proposition 1.7.3).
- `PaperLib.Combinatorics.Young.EdelmanGreene.{Bump,RowInsert,Insertion,TripleBump,Vexillary,TopRow,Dominant,CoxeterKnuth}`: Edelman–Greene insertion, Coxeter–Knuth invariance, Lascoux–Schützenberger's vexillary lemma, and Stanley's reduced-word theorem (`European J. Combin.` 5 (1984), Corollary 4.2).
