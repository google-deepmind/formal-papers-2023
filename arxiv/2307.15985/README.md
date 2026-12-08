# Inequalities among Two-Rowed Immanants of the $q$-Laplacian of Trees and Odd-Height Peaks in Generalized Dyck Paths (`arXiv:2307.15985`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Arbind Kumar Lal, Mukesh Kumar Nagar, and Sivaramakrishnan Sivasubramanian,
*Inequalities among two rowed immanants of the $q$-Laplacian of Trees and Odd height peaks in generalized Dyck paths*
(`arXiv:2307.15985`, J. Difference Equ. Appl. 28(2) (2022), 198–221).

## Formalization Notes

Formalization notes for Arbind Kumar Lal, Mukesh Kumar Nagar, and Sivaramakrishnan Sivasubramanian,
*Inequalities among two rowed immanants of the $q$-Laplacian of Trees and Odd height peaks in generalized Dyck paths*
(`arXiv:2307.15985`, `draft.tex` and `TwoRow.tex`).

### 1. Theorem 2: Reversed Inequality Direction

1. **Location**: `arXiv:2307.15985`, `draft.tex:276–285` (Theorem 2).
   The printed theorem states:
   > Let $T$ be a tree on $n \ge 5$ vertices and let $\mathcal{L}_q^T$ be its $q$-Laplacian. Then for $2 \le k \le \lfloor n/2 \rfloor$ and for all $q \in \mathbb{R}$, the normalized two-rowed immanants of $\mathcal{L}_q^T$ satisfy
   > $$\overline{\mathrm{TwoRow\_imm}}_{k-1}(\mathcal{L}_q^T) \le \overline{\mathrm{TwoRow\_imm}}_k(\mathcal{L}_q^T).$$

2. **Note**:
   The inequality direction in the display is reversed relative to the proof (`draft.tex:804–828`) and the surrounding text (`draft.tex:190–194`, Corollary 18 at `draft.tex:856–857`). Because $\frac{\alpha_{n,k,i}}{\alpha_{n,k,0}} \ge \frac{\alpha_{n,k+1,i}}{\alpha_{n,k+1,0}}$ (Lemma 16) and $a_i^T(q) \ge 0$ for all $i \ge 1$ and $q \in \mathbb{R}$, the normalized two-row immanants decrease as $k$ increases: $\overline{\mathrm{TwoRow\_imm}}_k(\mathcal{L}_q^T) \le \overline{\mathrm{TwoRow\_imm}}_{k-1}(\mathcal{L}_q^T)$. On the 5-vertex star tree $S_5$ at $k = 2$ and $q = 1$, $\overline{\mathrm{TwoRow\_imm}}_1(\mathcal{L}_1(S_5)) = 6 > \frac{24}{5} = \overline{\mathrm{TwoRow\_imm}}_2(\mathcal{L}_1(S_5))$.

3. **Lean counterexamples**:
   - `Papers.arxiv_2307_15985.erratum_thm_two_row_imm_ineqs_counterexample` ($S_5$, $k = 2$, $q = 1$)
   - `Papers.arxiv_2307_15985.erratum_thm_two_row_imm_ineqs_false` (universal negation of the reversed inequality for $n \ge 5$)
   in `Papers/arxiv-2307.15985/Errata.lean`.

4. **Amended statements**:
   - `Papers.arxiv_2307_15985.thm_two_row_imm_ineqs` and `Papers.arxiv_2307_15985.thm_two_row_imm_ineqs_fin` in `Papers/arxiv-2307.15985/MainTheorems.lean` establish $\overline{\mathrm{TwoRow\_imm}}_k(\mathcal{L}_q^T) \le \overline{\mathrm{TwoRow\_imm}}_{k-1}(\mathcal{L}_q^T)$ for all trees on $n \ge 5$ vertices, $2 \le k \le \lfloor n/2 \rfloor$, and $q \in \mathbb{R}$.

---

### 2. Remark 15: Reversed Inequality and Missing Bounds on $\ell$ and $k$

1. **Location**: `arXiv:2307.15985`, `draft.tex:746–757` (Remark 15, Equation (11)).
   The printed remark states that for positive integers $r, s$, all positive integers $\ell$, and all $k$:
   $$\frac{a_{\ell,k+1,s} - a_{\ell,k,s}}{a_{\ell,k+1,r+s} - a_{\ell,k,r+s}} \ge \frac{a_{\ell,k,s} - a_{\ell,k-1,s}}{a_{\ell,k,r+s} - a_{\ell,k-1,r+s}},$$
   and adds that Lemma 14 is the special case $r = s = 1$.

2. **Note**:
   First, the inequality sign $\ge$ is reversed relative to Lemma 14 (`TwoRow.tex:175–178`): at $r = s = 1$, $\ell = 3$, $k = 1$, the left-hand side equals $\frac{3}{9} = \frac{1}{3}$ while the right-hand side equals $\frac{2}{5}$, so $\frac{1}{3} < \frac{2}{5}$. Second, the remark omits bounds on $\ell$ and $k$: even after reversing $\ge$ to $\le$, for $r = s = 1$, $\ell = 2$, $k = 1$, we have $\frac{a_{2,2,1}-a_{2,1,1}}{a_{2,2,2}-a_{2,1,2}} = \frac{1}{2} > \frac{1}{3} = \frac{a_{2,1,1}-a_{2,0,1}}{a_{2,1,2}-a_{2,0,2}}$.

3. **Lean counterexamples**:
   - `Papers.arxiv_2307_15985.erratum_rem_more_general_ineq_counterexample` ($r = s = 1$, $\ell = 3$, $k = 1$, $\frac{2}{5} \not\le \frac{1}{3}$)
   - `Papers.arxiv_2307_15985.erratum_rem_more_general_ineq_ell_two_counterexample` ($r = s = 1$, $\ell = 2$, $k = 1$, $\frac{1}{2} \not\le \frac{1}{3}$)
   in `Papers/arxiv-2307.15985/Errata.lean`.

4. **Amended statements**:
   - Reversing $\ge$ to $\le$ and supplying the domain bounds $3 \le \ell$ and $0 \le k \le \ell - 1$, `Papers.arxiv_2307_15985.rem_more_general_ineq` and `Papers.arxiv_2307_15985.rem_more_general_ineq_int` (`Papers/arxiv-2307.15985/TwoRowRecurrence.lean`) prove the inequality in full generality for all $1 \le r$ and $1 \le s$, with strict denominator positivity proved in `trinomDiff_pos_of_ge_two` and `trinomDiff_pos_general`. The specialization $r = s = 1$ is Lemma 14, proved unconditionally via the differential trinomial recurrence in `Papers.arxiv_2307_15985.lem_ank_rec_div` and `lem_ank_rec` (`Papers/arxiv-2307.15985/TrinomialRecurrence.lean`).

---

### 3. Lemma 9 Part (1): Diagonal Case $k = \ell$

1. **Location**: `arXiv:2307.15985`, `TwoRow.tex:16–24` (Lemma 9, Part (1)).
   For $\ell \ge 2$ and $0 \le k \le \ell$, Part (1) states:
   $$\mathrm{last}_{\ell, k} = \mathrm{last}_{\ell-1, k} + \mathrm{last}_{\ell-1, k-1} + \mathrm{last}_{\ell-1, k-2},$$
   with the convention at `TwoRow.tex:13` that $\mathrm{last}_{m, j} = 0$ for $j > m$ or $j < 0$.

2. **Note**:
   With $\mathrm{last}_{\ell-1, \ell} = 0$, the identity holds for all $0 \le k \le \ell - 1$, but fails on the diagonal $k = \ell$ for every $\ell \ge 3$ (while holding accidentally at $\ell = 2$: $\mathrm{last}_{2,2} = 1 = 0 + 0 + 1$). Indeed, by palindromicity of $(1 + x + x^2)^{\ell - 1}$, $p_{\ell - 1, \ell} = p_{\ell - 1, \ell - 2}$, so the untruncated difference at $k = \ell$ is $\mathrm{last}_{\ell, \ell} = \mathrm{last}_{\ell - 1, \ell - 2}$ whereas the truncated sum has an extra positive term $\mathrm{last}_{\ell - 1, \ell - 1}$. At $\ell = k = 3$, $\mathrm{last}_{3,3} = 1 \ne 0 + 1 + 1 = 2$. (Had $\mathrm{last}_{\ell-1, \ell}$ been untruncated equal to $p_{\ell-1, \ell} - p_{\ell-1, \ell-1} = -\mathrm{last}_{\ell-1, \ell-1}$, it would violate positivity in Part (3) and Lemma 10.)

3. **Lean counterexamples**:
   - `Papers.arxiv_2307_15985.erratum_lem_ank_rec_1_diagonal_counterexample` ($\ell = k = 3$)
   - `Papers.arxiv_2307_15985.erratum_lem_ank_rec_1_diagonal_forall` (all $\ell \ge 3$)
   in `Papers/arxiv-2307.15985/Errata.lean`.

4. **Amended statements**:
   - `Papers.arxiv_2307_15985.lastTable_recurrence_lt` ($0 \le k < \ell$) and `Papers.arxiv_2307_15985.lastTable_self` ($\mathrm{last}_{\ell,\ell} = \mathrm{last}_{\ell-1,\ell-2}$ for $\ell \ge 2$) in `Papers/arxiv-2307.15985/TrinomialRecurrence.lean`.

---

### 4. Lemma 11: Failure at $(\ell, k) \in \{(3, 1), (4, 3), (6, 5)\}$

1. **Location**: `arXiv:2307.15985`, `TwoRow.tex:93–98` (Lemma 11).
   For $\ell \ge 3$ and $1 \le k \le \ell - 1$, the lemma states:
   $$\frac{\mathrm{last}_{\ell, k+1}}{\mathrm{last}_{\ell-1, k}} \le \frac{\mathrm{last}_{\ell, k}}{\mathrm{last}_{\ell-1, k-1}}.$$

2. **Note**:
   As a consequence of the diagonal boundary relation $\mathrm{last}_{\ell, \ell} = \mathrm{last}_{\ell - 1, \ell - 2}$, the inequality fails at three boundary pairs for $\ell \in \{3, 4, 6\}$ before stabilizing for $\ell \ge 7$ (while holding at $(\ell, k) = (3, 2)$, $(4, 1..2)$, and $(6, 1..4)$, as well as all $\ell = 5$):
   - $(\ell, k) = (3, 1)$: $\frac{\mathrm{last}_{3,2}}{\mathrm{last}_{2,1}} = \frac{3}{1} = 3 > 2 = \frac{2}{1} = \frac{\mathrm{last}_{3,1}}{\mathrm{last}_{2,0}}$;
   - $(\ell, k) = (4, 3)$: $\frac{\mathrm{last}_{4,4}}{\mathrm{last}_{3,3}} = \frac{3}{1} = 3 > 2 = \frac{6}{3} = \frac{\mathrm{last}_{4,3}}{\mathrm{last}_{3,2}}$;
   - $(\ell, k) = (6, 5)$: $\frac{\mathrm{last}_{6,6}}{\mathrm{last}_{5,5}} = \frac{15}{6} = \frac{5}{2} > \frac{12}{5} = \frac{36}{15} = \frac{\mathrm{last}_{6,5}}{\mathrm{last}_{5,4}}$.

3. **Lean counterexample**:
   - `Papers.arxiv_2307_15985.erratum_lem_ank_rec_2_counterexamples` in `Papers/arxiv-2307.15985/Errata.lean`.

4. **Amended statements**:
   - `Papers.arxiv_2307_15985.lem_ank_rec_2_repaired` proves the inequality for all $\ell \ge 7$ and $1 \le k \le \ell - 1$, and `lem_ank_rec_2_five` proves the $\ell = 5$ case (`Papers/arxiv-2307.15985/TrinomialRecurrence.lean`).

---

### 5. Corollary 12: Failure at $(\ell, k) \in \{(3, 1), (4, 3), (6, 5)\}$

1. **Location**: `arXiv:2307.15985`, `TwoRow.tex:127–136` (Corollary 12).
   For $\ell \ge 3$ and $1 \le k \le \ell - 1$, Parts (1) and (2) state:
   $$\frac{\mathrm{last}_{\ell, k+1}}{\mathrm{last}_{\ell, k}} \le \frac{\mathrm{last}_{\ell-1, k}}{\mathrm{last}_{\ell-1, k-1}}, \qquad \frac{\mathrm{last}_{\ell, k+1}}{\mathrm{last}_{\ell, k}} \le \frac{\mathrm{last}_{\ell-r, k+1-r}}{\mathrm{last}_{\ell-r, k-r}} \quad (1 \le r \le k).$$

2. **Note**:
   Rearranging the same pairs from Note 4 refutes both Part (1) and Part (2) (at $r = 1$) at $(\ell, k) \in \{(3, 1), (4, 3), (6, 5)\}$ (while Part (1) continues to hold at $(3, 2)$, $(4, 1..2)$, $(6, 1..4)$, and $\ell = 5$):
   - $(\ell, k) = (3, 1)$: $\frac{\mathrm{last}_{3,2}}{\mathrm{last}_{3,1}} = \frac{3}{2} > 1 = \frac{\mathrm{last}_{2,1}}{\mathrm{last}_{2,0}}$;
   - $(\ell, k) = (4, 3)$: $\frac{\mathrm{last}_{4,4}}{\mathrm{last}_{4,3}} = \frac{1}{2} > \frac{1}{3} = \frac{\mathrm{last}_{3,3}}{\mathrm{last}_{3,2}}$;
   - $(\ell, k) = (6, 5)$: $\frac{\mathrm{last}_{6,6}}{\mathrm{last}_{6,5}} = \frac{5}{12} > \frac{2}{5} = \frac{\mathrm{last}_{5,5}}{\mathrm{last}_{5,4}}$.

3. **Lean counterexamples**:
   - `Papers.arxiv_2307_15985.erratum_cor_ank_rec_counterexamples` and `Papers.arxiv_2307_15985.erratum_cor_ank_rec_part2_counterexamples` in `Papers/arxiv-2307.15985/Errata.lean`.

4. **Amended statements and effect on Lemma 14**:
   - `Papers.arxiv_2307_15985.cor_ank_rec_part1_repaired` ($\ell \ge 7$), `cor_ank_rec_part1_five` ($\ell = 5$), and `cor_ank_rec_part2_repaired` ($1 \le r \le k$ and $r + 6 \le \ell$) in `Papers/arxiv-2307.15985/TrinomialRecurrence.lean`.
   - Note that although the paper's proof of Lemma 14 (`TwoRow.tex:215–218`, where $\ell$ also appears with a typo $n - r$ for $\ell - r$) invokes Corollary 12 for all $1 \le r \le k$, the statement Lemma 14 itself remains **true for all $\ell \ge 3$ and $1 \le k \le \ell - 1$** and is proved unconditionally in `Papers.arxiv_2307_15985.lem_ank_rec` via the differential trinomial recurrence (`trinom_deriv_rec`, `trinom_step_identity`).

---

### 6. Lemma 4: Missing Hypothesis $2k \le n$

1. **Location**: `arXiv:2307.15985`, `draft.tex:484, 488–492` (Lemma 4).
   With the convention $\alpha_{n,k,i} = 0$ for $k > \lfloor n/2 \rfloor$ or $i > \lfloor n/2 \rfloor$ (`draft.tex:484`), the lemma states for all $n \ge 3$ and $i \le \lfloor (n - 1)/2 \rfloor$ (with no bound on $k$):
   $$\alpha_{n, k, i} = \alpha_{n-1, k, i} + \alpha_{n-1, k-1, i}.$$

2. **Note**:
   When $2k > n$, the convention gives $\alpha_{n, k, i} = 0$ and $\alpha_{n-1, k, i} = 0$, whereas $\alpha_{n-1, k-1, i}$ can be strictly positive (specifically when $2(k - 1) \le n - 1$, i.e., $2k = n + 1$ for odd $n$). For instance:
   - at $(n, k, i) = (5, 3, 0)$: $\alpha_{5, 3, 0} = 0 \ne 0 + 2 = \alpha_{4, 3, 0} + \alpha_{4, 2, 0}$;
   - at $(n, k, i) = (3, 2, 0)$: $\alpha_{3, 2, 0} = 0 \ne 0 + 1 = \alpha_{2, 2, 0} + \alpha_{2, 1, 0}$.

3. **Lean counterexample**:
   - `Papers.arxiv_2307_15985.erratum_lem_murn_naka_based_recur_counterexample` in `Papers/arxiv-2307.15985/Errata.lean`.

4. **Formalized statement**:
   - `Papers.arxiv_2307_15985.twoRowAlpha_add_one` in `Papers/arxiv-2307.15985/Defs.lean` establishes $\alpha_{m+1, k, i} = \alpha_{m, k, i} + \alpha_{m, k-1, i}$ under the natural hypothesis $2k \le m + 1$ (and $2i \le m$).

## Source & Attribution

- **Title**: *Inequalities among two rowed immanants of the $q$-Laplacian of Trees and Odd height peaks in generalized Dyck paths*
- **Author(s)**: Arbind Kumar Lal, Mukesh Kumar Nagar, Sivaramakrishnan Sivasubramanian
- **Copyright**: Copyright © 2023 Arbind Kumar Lal, Mukesh Kumar Nagar, Sivaramakrishnan Sivasubramanian (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.15985 (`arXiv:2307.15985v1`); DOI: https://doi.org/10.1080/10236198.2022.2035727; Journal of Difference Equations and Applications (2022), 28(2) 198-221
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalizable compiled definitions, lemmas, propositions, theorems, corollaries, remarks, and worked numerical/diagrammatic examples of `arXiv:2307.15985` (`draft.tex` and `TwoRow.tex`) are formalized inside `namespace Papers.arxiv_2307_15985` and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms:

- **Tree $q$-Laplacian & generalized tree shift (`PaperLib.Combinatorics.SpectralGraph.*`)**: canonical $q$-Laplacian matrices `SimpleGraph.qLaplacian`, generating polynomials `qLaplacianPoly` and `qLaplacianGenPoly`, vertex-orientation / matching coefficient identities, rooted-tree dynamic programming positivity (`thm_mh-gts-nonneg`), Csikvári's generalized tree shift poset (`GenTreeShiftCovers`, `GenTreeShiftLE`), and Nagar–Sivasubramanian bivariate monotonicity along $\mathrm{GTS}_n$.
- **Hook & two-row immanants (`Defs`, `MainTheorems`)**: normalized Specht immanants `normSpechtImmanant`, hook immanants `hookNormImm` and hook inequalities (Theorem 1, Equation (2)), two-row expansions (Lemma 3, Equation (5)), Murnaghan–Nakayama branching (Lemma 4, Remark 6), repaired two-row inequalities (Theorem 2), the $n = 4$ path/star analysis (Remark 17), $\mathrm{GTS}_n$ poset monotonicity (Corollary 18), and the $n = 6, 7, 8$ tables (Example 5).
- **Two-row generating polynomials & trinomial inequalities (`TrinomialRecurrence`, `TwoRowRecurrence`)**: mediant inequalities (Lemma 7, Lemma 10), differential/step recurrences and central trinomial ratio bounds, generating-polynomial difference formula (Lemma 19), nonnegativity/positivity of $\alpha_{n,k,i}$, binomial–Riordan expansion (Lemma 25), $0 \le k \le \ell \le 9$ table (Example 13), repaired Lemma 9 / Lemma 11 and Corollary 12 (including $\ell = 5$ in `cor_ank_rec_part1_five`), the repaired general $(r, s)$ inequality (Remark 15 for $r, s \ge 1, \ell \ge 3, 0 \le k \le \ell - 1$), and the full proof of Lemma 14, Lemma 8, and Lemma 16.
- **Lattice paths, SYT, and probabilistic interpretations (`LatticePaths`, `PathBijections`, `ProbabilisticSYT`)**: generalized Dyck paths `NLP`, `UHD` paths, generalized Riordan paths `GRP`, Callan's bijection (Lemma 21, Figure 1, Example 23), 2-step doubling (Lemma 24, Figure 2, Figure 3), odd-peak subset interleaving (Lemma 27, Catalan–Riordan identity in Remark 29, $n = 8$ illustration in Figures 4–5), odd-length step splitting (Lemma 30), SYT–Dyck bijection (Remark 20), and probabilistic monotonicity (Lemma 31, Lemma 32).
- **Source statement discrepancies & repairs (`Errata`, `## Formalization Notes`)**: genuine-carrier counterexamples, formal disproofs, and repairs for six local statement discrepancies in `draft.tex` / `TwoRow.tex` (Theorem 2, Remark 15, Lemma 9, Lemma 11, Corollary 12, Lemma 4), alongside repaired formalizations used downstream (in particular, Remark 15 at `draft.tex:746–757` is both disproved in its printed $\ge$/unbounded form and repaired in full generality for $1 \le r$, $1 \le s$, $3 \le \ell$, $0 \le k \le \ell - 1$ by `rem_more_general_ineq`, while Lemma 14 is proved unconditionally via the central trinomial differential recurrence).

To build this formalization:

```bash
lake build
```

## Module Map & Source Correspondence

| Module | Contents & Source Correspondence (`arXiv:2307.15985`) |
|---|---|
| [`Papers/arxiv_2307_15985/`](Papers/arxiv_2307_15985/) | Umbrella module re-exporting all eight paper leaves. |
| [`Papers/arxiv-2307.15985/LatticePaths.lean`](Papers/arxiv_2307_15985/LatticePaths.lean) | Generalized Dyck paths `NLP`, `UHDPath`, `GRP`, Callan's bijection (Lemma 21, Figure 1, Example 23), odd-height peak blocks, and `riordanDyckEquiv` (Lemma 24, `riordanDyck_example_four_two`). |
| [`Papers/arxiv-2307.15985/PathBijections.lean`](Papers/arxiv_2307_15985/PathBijections.lean) | Odd-peak subset interleaving (Lemma 27), odd-length splitting (Lemma 30), and the two-row SYT–Dyck bijection (Remark 20). |
| [`Papers/arxiv-2307.15985/Defs.lean`](Papers/arxiv_2307_15985/Defs.lean) | Normalized immanants, Chan--Lam coefficients `alpha` / `twoRowAlpha`, tree expansions (Lemma 3, Equation (5)), zero-row dimension (Remark 6), hook closed forms, and branching (Lemma 4). |
| [`Papers/arxiv-2307.15985/TrinomialRecurrence.lean`](Papers/arxiv_2307_15985/TrinomialRecurrence.lean) | Trinomial coefficients, `lastTable`, mediant lemmas (Lemma 7, Lemma 10), Table 1 (Example 13), repaired Lemma 11 / Corollary 12 (including `cor_ank_rec_part1_five`), and unconditional proof of Lemma 14. |
| [`Papers/arxiv-2307.15985/TwoRowRecurrence.lean`](Papers/arxiv_2307_15985/TwoRowRecurrence.lean) | Palindromicity, generating polynomial difference (Lemma 19), positivity of `twoRowAlpha`, binomial--Riordan identity (Lemma 25), repaired general $(r, s)$ inequality `rem_more_general_ineq` (Remark 15), Lemma 8, and Lemma 16 (plus cross-multiplied forms). |
| [`Papers/arxiv-2307.15985/MainTheorems.lean`](Papers/arxiv_2307_15985/MainTheorems.lean) | Hook immanant inequalities (Theorem 1, Equation (2)), repaired Theorem 2, $n = 4$ remark (Remark 17), $\mathrm{GTS}_n$ monotonicity (Corollary 18), and $n = 6, 7, 8$ tables (Example 5, `example_ratio_table_six`, `example_poly_seq_seven_eight`). |
| [`Papers/arxiv-2307.15985/ProbabilisticSYT.lean`](Papers/arxiv_2307_15985/ProbabilisticSYT.lean) | Combinatorial interpretations (Lemma 24, Lemma 27, Remark 29, `example_catalan_four_paths`, Lemma 30) and probabilistic monotonicity (Lemma 31, Lemma 32). |
| [`Papers/arxiv-2307.15985/Errata.lean`](Papers/arxiv_2307_15985/Errata.lean) | Counterexamples and formal disproofs for the six compiled statement discrepancies. |

### Supporting `PaperLib` Modules

- `PaperLib.Combinatorics.SpectralGraph.QLaplacian`: canonical graph $q$-Laplacian, matching-polynomial expansion, and Specht immanant bridge on trees.
- `PaperLib.Combinatorics.SpectralGraph.QLaplacianTree`: rooted-tree dynamic programming decomposition and bivariate coefficientwise nonnegativity.
- `PaperLib.Combinatorics.SpectralGraph.GeneralizedTreeShift`: leaf-pruning recurrence, $q$-Laplacian polynomial nonnegativity, and the isomorphism-closed $\mathrm{GTS}_n$ poset.
- `PaperLib.Combinatorics.SpectralGraph.TreeShiftMonotonicity`: bilinear path-transfer matrix representation and $\mathrm{GTS}_n$ monotonicity.
