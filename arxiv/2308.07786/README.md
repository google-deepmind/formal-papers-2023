# Box dimension of generalized affine fractal interpolation functions (II)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Lai Jiang and Huo-Jun Ruan, *"Box dimension of generalized affine fractal interpolation functions (II)"* (`arXiv:2308.07786v2`, Journal of Fractal Geometry, 2025, DOI `10.4171/jfg/165`, compiled TeX source `FIF-JR-July2324.tex`).

Every compiled definition, lemma, theorem, corollary, remark, and valid computational example in `arXiv:2308.07786v2` (`FIF-JR-July2324.tex`) is formalized with `sorry`-free proofs using only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) — with zero external `megatheorem` axioms. The sole open statement in the paper, Section 6.2 Conjecture 6.1 (`FIF-JR-July2324.tex:1365-1368`, with no downstream dependents), is false under the standing conditions (A1)–(A3) and is explicitly disproved in Lean (`Papers.arxiv_2308_07786.section_6_2_conjecture_false`, witnessed by `Papers.arxiv_2308_07786.conjCounterexampleFIF` and `Papers.arxiv_2308_07786.conjCounterexampleFIF_valid`), alongside the repair of the Example 6.1 endpoint typo (`FIF-JR-July2324.tex:1287`; see `## Formalization Notes`).

## Source & Attribution

- **Title**: *Box dimension of generalized affine fractal interpolation functions (II)*
- **Author(s)**: Lai Jiang, Huo-Jun Ruan
- **Copyright**: Copyright © 2023 Lai Jiang, Huo-Jun Ruan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.07786 (`arXiv:2308.07786v2`); DOI: https://doi.org/10.4171/jfg/165
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

1. **Disproof of Section 6.2 Conjecture 6.1 (`FIF-JR-July2324.tex:1365-1368`, `arXiv:2308.07786v2`)**:
   Conjecture 6.1 asserts that every generalized affine FIF satisfying conditions (A1)–(A3) has $\rho_* = \rho^*$ and satisfies $\dim_B \Gamma f = 1 + \log_N \rho_{\mathbf{S}}$ whenever $\mathrm{Var}(f, I) = \infty$ and $\rho_{\mathbf{S}} > 1$ (and $\dim_B \Gamma f = 1$ otherwise; no downstream results depend on Conjecture 6.1).
   In `arXiv:2308.07786v2`, vertical scaling functions $S_n$ are required only to be continuous and of bounded variation with $|S_n(x)| < 1$ on $I$, without excluding $S_n$ that vanish identically on large subintervals. Taking $I = [0, 1]$, $N = 5$, equidistant knots $x_n = n/5$, interpolation values $y_0 = \cdots = y_5 = 0$,
   $$S_0(x) = S_1(x) = \frac{4}{5}\min\bigl(1, \max(0, 9 - 20x)\bigr), \quad S_2(x) = 0, \quad S_3(x) = S_4(x) = \frac{3}{4}\min\bigl(1, \max(0, 20x - 11)\bigr),$$
   and forcing functions $q_3(x) = \max(0, 1 - |50x/3 - 11|)$ with $q_0 = q_1 = q_2 = q_4 = 0$, all standing hypotheses (A1)–(A3) and all join-up conditions hold (`Papers.arxiv_2308_07786.conjCounterexampleFIF`, `conjCounterexampleFIF_valid`). Because the supports $[0, 9/20]$ and $[11/20, 1]$ are separated by a gap of $1/10 > 5^{-2}$, every column sum of $\overline{M}_k$ ($k \ge 2$) is at most $\max(8/5, 3/2) = 8/5$, while the indicator vector on $[0, 2/5]$ shows $\rho(\underline{M}_k) \ge 8/5$, giving $\rho_* = \rho^* = 8/5 > 1$ (`conjCounterexampleFIF_rhoInf_eq_rhoSup`). Meanwhile $f \equiv 0$ on $[0, 18/25]$ decouples the $\{0, 1\}$-block completely from the tent forcing $q_3$, so for $p \ge 2$ the oscillation sums satisfy $O_{p+1}(f, [0, 1]) = \frac{3}{2} O_p(f, [0, 1]) + O_p(q_3, [0, 1])$ with $O_2(f, [0, 1]) \ge 1$ and $O_p(q_3, [0, 1]) \le 2$, yielding $\mathrm{Var}(f, [0, 1]) = \infty$ (`conjCounterexampleFIF_eVariationOn_eq_top`) and $\dim_B \Gamma f = 1 + \log(3/2)/\log 5 < 1 + \log(8/5)/\log 5$ (`conjCounterexampleFIF_hasBoxDim`, `section_6_2_conjecture_false`).

2. **Example 6.1 endpoint specification (`exam-1`, `FIF-JR-July2324.tex:1287`, `arXiv:2308.07786v2`)**:
   Line 1287 of `FIF-JR-July2324.tex` specifies $y_0 = y_2 = 2$ and $y_1 = y_3 = 1/2$, which fails the right join-up condition at $n = 1$: $S_1(1) y_3 + q_1(1) = \frac{1}{2} \cdot \frac{1}{2} + \cos(2\pi/3) = -\frac{1}{4} \neq \frac{1}{2} = y_1$ (`Papers.arxiv_2308_07786.example_6_1_literal_endpoints_fail`). Transposing $y_1$ and $y_2$ to $y_0 = y_3 = 2$ and $y_1 = y_2 = 1/2$ (`Papers.arxiv_2308_07786.example61FIF`) satisfies all six join-up equations and matches Figure 1 (`Fig10.png`) as well as all subsequent bounds and calculations in Example 6.1 ($M_f \le 4$, $O_6(f, I) > 8\pi$, $\mathrm{Var}(f, I) = \infty$, $\overline{M}_1$, $\underline{M}_1$, and $\dim_B \Gamma f = 1 + \log \rho_{\mathbf{S}}/\log 3$).

3. **Typographical and scope clarifications in `arXiv:2308.07786v2`**:
   - On `FIF-JR-July2324.tex:295`, the prose remark mentions $\mathcal{ZM}(\mathbf{S}) \ge N - 2$ when pointing to Section 3; Section 3.3 (`FIF-JR-July2324.tex:540`) defines and uses $\mathcal{ZM}(\mathbf{S}) \le N - 2$ throughout (`Lemmas 3.7–3.9`, `Theorems 3.11, 4.7`). The formalization uses $\mathcal{ZM}(\mathbf{S}) \le N - 2$ (`G.zeroMult ≤ G.N - 2`).
   - In Corollary 5.6 (`cor:3-8`, `FIF-JR-July2324.tex:1211`), $\gamma(0) > 1$ denotes the constant value $\gamma_0 > 1$ of $\gamma$ on $I = [x_0, x_N]$; `Papers.arxiv_2308_07786.GenAffineFIF.hasBoxDim_graphSet_fif_of_const_sumFunc_sum_q` states this with constant value $\gamma_0$ on $I$ and generalizes nonnegativity ($S_n \ge 0$) to common sign ($(\forall n, x \in I,\, 0 \le S_n(x)) \lor (\forall n, x \in I,\, S_n(x) \le 0)$).
   - Theorem 4.9 (`thm-bdim`, `FIF-JR-July2324.tex:1056`) and Theorem 2.2(3) (`thm:Main-Results-2`, `FIF-JR-July2324.tex:286`) are proved in `Papers.arxiv_2308_07786.GenAffineFIF.hasBoxDim_graphSet_fif_of_rhoInf_eq_rhoSup` and `theorem_2_2` without needing the extra $\mathcal{ZM}(\mathbf{S}) \le N - 2$ / $\gamma_* \ge 1$ assumption (via the giant primitive communicating class construction in `GiantSCC`), which strictly implies the stated formulations.

## Module Architecture

Package modules: [`Papers/arxiv_2308_07786/`](Papers/arxiv_2308_07786/). All formal declarations live in `namespace Papers.arxiv_2308_07786`.

| Module | Contents & `arXiv:2308.07786v2` Coverage |
| --- | --- |
| [`Defs.lean`](Papers/arxiv_2308_07786/Defs.lean) | Core structures (`GenAffineFIF` under `(A1)`–`(A3)` with continuous BV `S_i`, `q_i`), `zeroMultAt`/`zeroMult`, `subIcc`, `osc`, `oscSum`, `sumFunc`, `gammaSup`, `gammaInf`, `upperMat`, `lowerMat`, `rhoSup`, `rhoInf`, `oscVec`, `errVec` |
| [`FIFExistence.lean`](Papers/arxiv_2308_07786/FIFExistence.lean) | Banach fixed-point existence, continuity, interpolation, uniqueness, and IFS graph invariance (`G.fif`, `graphSet_fif_invariant`) |
| [`BoxDimOsc.lean`](Papers/arxiv_2308_07786/BoxDimOsc.lean) | Box dimension characterizations via oscillation sums and total variation (`Lemma 4.1`/`lem:box-dim-new`, `Lemma 4.2`/`lem:VarOinfty`) |
| [`SumFuncDim.lean`](Papers/arxiv_2308_07786/SumFuncDim.lean) | Oscillation passing estimates (`Lemma 4.3`/`lem:osci-1`, `Lemma 4.4`/`lem:osci-2`) and $\gamma^*$/$\gamma_*$ box dimension theory (`Section 5`: `Lemma 5.1`, `Theorem 5.2`, `Remarks 5.3–5.4`, `Theorem 5.5`, `Corollary 5.6`) |
| [`MatrixMonotonicity.lean`](Papers/arxiv_2308_07786/MatrixMonotonicity.lean) | Perron–Frobenius foundations (`Lemmas 3.1–3.2`), monotonicity & convergence of $\rho(\overline{M}_k), \rho(\underline{M}_k)$ (`Theorems 3.3–3.4`), and $\rho_* = \rho^*$ for positive $|S_i|$ (`Theorem 3.5`) |
| [`MatrixPrimitivity.lean`](Papers/arxiv_2308_07786/MatrixPrimitivity.lean) | Primitivity of $\overline{M}_k$ (`Lemma 3.6`), zero-multiplicity criteria and eventual primitivity of $\underline{M}_k$ (`Lemmas 3.7–3.10`, `Theorem 3.11`) |
| [`GiantSCC.lean`](Papers/arxiv_2308_07786/GiantSCC.lean) | Giant primitive communicating class $C$ of $\underline{M}_k$ when $\rho_* > 1$ with subcritical $\overline{M}_k$-complement block (`exists_giant_primitive_scc_lowerMat`) |
| [`MatrixBoxDim.lean`](Papers/arxiv_2308_07786/MatrixBoxDim.lean) | Vector oscillation recurrences (`Lemma 4.5`/`lem:2-3`), matrix box dimension bounds & exact formula (`Theorems 4.6, 4.7, 4.9`, `Remark 4.8`, `Corollary 4.10`, `Theorem 2.1`, `Theorem 2.2`) |
| [`Examples.lean`](Papers/arxiv_2308_07786/Examples.lean) | Classical Weierstrass graph box dimension and Example 6.1 (`exam-1`: disproof of literal endpoint typo, repaired `example61FIF`, $M_f \le 4$, certified $O_6(f, [0,1]) > 8\pi$, $\mathrm{Var}(f, [0,1]) = \infty$, $\overline{M}_1, \underline{M}_1$, box dimension) |
| [`ConjectureCounterexample.lean`](Papers/arxiv_2308_07786/ConjectureCounterexample.lean) | 5-piece FIF counterexample (`conjCounterexampleFIF`, `conjCounterexampleFIF_valid`) and disproof `section_6_2_conjecture_false` of Section 6.2 Conjecture 6.1 |

## Source-to-Lean Statement Mapping (`arXiv:2308.07786v2`)

| Paper Result (`FIF-JR-July2324.tex`) | Lean Declaration (`Papers.arxiv_2308_07786.*`) | Notes |
| --- | --- | --- |
| Standing FIF Existence (§2.1, L204–226) | `GenAffineFIF.fif`, `GenAffineFIF.continuous_fif`, `GenAffineFIF.continuousOn_fif`, `GenAffineFIF.fif_knot`, `GenAffineFIF.fif_LMap`, `GenAffineFIF.eqOn_fif_of_functional_eq`, `GenAffineFIF.graphSet_fif_invariant` | `FIFExistence.lean` |
| Theorem 2.1 (`thm:Main-Results-1`, L261) | `GenAffineFIF.theorem_2_1` | `MatrixBoxDim.lean` |
| Theorem 2.2 (`thm:Main-Results-2`, L275) | `GenAffineFIF.theorem_2_2` | Part 3 drops $\gamma_* \ge 1$ via `GiantSCC` |
| Lemmas 3.1–3.2 (`th:PF`, `th:PFN`, L330–344) | `perron_frobenius_irreducible`, `perron_frobenius_nonneg` | `MatrixMonotonicity.lean` |
| Theorem 3.3 (`thm:rho-upstar-exist`, L358) | `GenAffineFIF.perronRoot_upperMat_antitone`, `GenAffineFIF.tendsto_perronRoot_upperMat` | `MatrixMonotonicity.lean` |
| Theorem 3.4 (`thm:rho-lowstar-exist`, L407) | `GenAffineFIF.perronRoot_lowerMat_monotone`, `GenAffineFIF.tendsto_perronRoot_lowerMat` | `MatrixMonotonicity.lean` |
| Theorem 3.5 (`thm:rho-lowstar-equal`, L419) | `GenAffineFIF.rhoInf_eq_rhoSup_of_pos_S` | `MatrixMonotonicity.lean` |
| Lemma 3.6 (`lem:primitive`, L517) | `GenAffineFIF.upperMat_pow_pos`, `GenAffineFIF.isPrimitive_upperMat` | `MatrixPrimitivity.lean` |
| Lemma 3.7 (`lem:gamma-1-p`, L539) | `GenAffineFIF.zeroMult_le_sub_two_of_one_le_gammaInf` | `MatrixPrimitivity.lean` |
| Lemma 3.8 (`lem:zero point separation`, L562) | `GenAffineFIF.exists_row_col_pos_card_lowerMat` | `MatrixPrimitivity.lean` |
| Lemma 3.9 (`lem:mk positive`, L591) | `GenAffineFIF.exists_row_col_pos_card_lowerMat_pow` | `MatrixPrimitivity.lean` |
| Lemma 3.10 (`lem:prim-crit`, L666) | `isPrimitive_of_isIrreducible_of_pos_diag` | `MatrixPrimitivity.lean` |
| Theorem 3.11 (`th:4-11`, L682) | `GenAffineFIF.exists_isPrimitive_lowerMat`, `exists_isPrimitive_lowerMat_of_gammaInf` | `MatrixPrimitivity.lean` |
| Lemma 4.1 (`lem:box-dim-new`, L765) | `lowerBoxDim_graphSet_ge_liminf_oscSum`, `upperBoxDim_graphSet_le_limsup_oscSum` | `BoxDimOsc.lean` |
| Lemma 4.2 (`lem:VarOinfty`, L779) | `tendsto_oscSum_eVariationOn`, `oscSum_le_eVariationOn`, `tendsto_oscSum_atTop_of_eVariationOn_eq_top` | `BoxDimOsc.lean` |
| Lemma 4.3 (`lem:osci-1`, L819) | `GenAffineFIF.osc_LMap_le`, `GenAffineFIF.osc_LMap_ge` | `SumFuncDim.lean` |
| Lemma 4.4 (`lem:osci-2`, L849) | `GenAffineFIF.abs_osc_LMap_sub_le` | `SumFuncDim.lean` |
| Lemma 4.5 (`lem:2-3`, L895) | `GenAffineFIF.oscSum_LMap_subIcc_le`, `GenAffineFIF.oscSum_LMap_subIcc_ge`, `GenAffineFIF.oscVec_fif_succ_le`, `GenAffineFIF.oscVec_fif_succ_ge` | `MatrixBoxDim.lean` |
| Theorem 4.6 (`th:upper-Bdim`, L934) | `GenAffineFIF.upperBoxDim_graphSet_fif_le_rhoSup` | `MatrixBoxDim.lean` |
| Theorem 4.7 (`th:lower-Bdim`, L978) | `GenAffineFIF.lowerBoxDim_graphSet_fif_ge_rhoInf`, `lowerBoxDim_graphSet_fif_ge_rhoInf_of_gammaInf` | `MatrixBoxDim.lean` |
| Remark 4.8 (L1052) | `GenAffineFIF.eVariationOn_fif_subIcc_eq_top` | `MatrixBoxDim.lean` |
| Theorem 4.9 (`thm-bdim`, L1056) | `GenAffineFIF.hasBoxDim_graphSet_fif_of_rhoInf_eq_rhoSup` | Drops $\mathcal{ZM} \le N - 2$ via `GiantSCC` |
| Corollary 4.10 (`cor:5-7`, L1073) | `GenAffineFIF.hasBoxDim_graphSet_fif_of_pos_S` | `MatrixBoxDim.lean` |
| Lemma 5.1 (`lem:Osci-rec-est`, L1093) | `GenAffineFIF.oscSum_fif_succ_le`, `GenAffineFIF.oscSum_fif_succ_ge` | `SumFuncDim.lean` |
| Theorem 5.2 (`thm:Bdim-gammaStar`, L1124) | `GenAffineFIF.thm_Bdim_gammaStar` | `SumFuncDim.lean` |
| Remark 5.3 (`remark:3-5`, L1161) | `GenAffineFIF.eVariationOn_fif_eq_top_iff_exists_oscSum_gt` | `SumFuncDim.lean` |
| Remark 5.4 (`remark:3-6`, L1172) | `GenAffineFIF.oscSum_fif_succ_ge_of_same_sign`, `eVariationOn_fif_eq_top_iff_of_nonneg_S` | `SumFuncDim.lean` |
| Theorem 5.5 (`thm:Bdim-gamma`, L1191) | `GenAffineFIF.hasBoxDim_graphSet_fif_of_const_sumFunc` | `SumFuncDim.lean` |
| Corollary 5.6 (`cor:3-8`, L1210) | `GenAffineFIF.hasBoxDim_graphSet_fif_of_const_sumFunc_sum_q` | Generalizes $S_n \ge 0$ to common sign |
| Classical Weierstrass (§6.1, L1259) | `hasBoxDim_graphSet_weierstrass` | `Examples.lean` |
| Example 6.1 (`exam-1`, L1273) | `example_6_1_literal_endpoints_fail`, `example61FIF`, `example61FIF_gammaInf`, `example61FIF_gammaSup`, `example61FIF_maxAbsF_le_four`, `example61FIF_oscSum_six_gt_eight_pi`, `example61FIF_eVariationOn_eq_top`, `example61FIF_upperMat_one`, `example61FIF_lowerMat_one`, `example61FIF_hasBoxDim` | Typo $y_1, y_2$ repaired (see Note 2) |
| Conjecture 6.1 (§6.2, L1365) | `conjCounterexampleFIF`, `conjCounterexampleFIF_valid`, `section_6_2_conjecture_false` | Disproved (see Note 1) |

## Verification

```bash
lake build
```
