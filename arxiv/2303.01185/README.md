# A Polynomial Time Algorithm for Calculating Fourier-Dedekind Sums

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The following typographical discrepancy was observed in the compiled LaTeX source
`FDsums4.tex` (`arXiv:2303.01185v1` / `arXiv:2303.01185v1`, Guoce Xin
and Xinyu Xu, *A polynomial time algorithm for calculating Fourier-Dedekind sums*).

### 1. Missing factor $1 / b = 1 / 7$ in the subtracted pole term of Example 6

- **Source location**: `FDsums4.tex`, Section 2.2, Example 6,
  lines 313 and 325 (`arXiv:2303.01185v1`).
- **Printed statement**: Following the five-term rational expansion of $Q_z(z_1, z_2, z_3)$ for
  $s_4(4, 3, 5; 7)$ (lines 297–309), lines 313 and 325 write
  $$s_4(4, 3, 5; 7) = \left(Q_z - \frac{1}{(1 - z_1)(1 - z_2)(1 - z_3)}\right)\Bigg|_{z_i = 1}
    = \frac{1}{7},$$
  omitting the factor $1 / b = 1 / 7$ in front of $\frac{1}{(1 - z_1)(1 - z_2)(1 - z_3)}$ (compare
  Corollary 4 at line 243 and the general formula at line 278, which include
  $\frac{1}{b(1 - z_1) \cdots (1 - z_d)}$).
- **Counterexamples (`Papers.arxiv_2303_01185.paramCT_example6_unscaled_not_tendsto` and
  `Papers.arxiv_2303_01185.example6_unscaled_not_tendsto` in
  `Papers/arxiv_2303_01185/Examples.lean`)**: Because $Q_z(z_1, z_2, z_3)$ has leading polar term
  $\frac{1}{7 (1 - z_1)(1 - z_2)(1 - z_3)}$ near $(1, 1, 1)$, subtracting the unscaled term
  $\frac{1}{(1 - z_1)(1 - z_2)(1 - z_3)}$ leaves a nonzero triple pole. Directly on
  `paramFourierDedekindCT 4 ![4, 3, 5] 7` over the punctured neighborhood
  $\{z \in \mathbb{C}^3 \mid \forall j, z_j \ne 1\}$ of $(1, 1, 1)$
  (`paramCT_example6_unscaled_not_tendsto`), as well as on `example6RationalExpr` along
  $(1 + t, 1 + 2 t, 1 + 3 t)$ as $t \to 0$ (`example6_unscaled_not_tendsto`), the unscaled
  expression does not converge to any finite complex limit $L$ (in particular not to $1 / 7$).
- **Amended statement
  (`Papers.arxiv_2303_01185.tendsto_example6RationalExpr_sub_seventh_nhdsWithin`,
  `Papers.arxiv_2303_01185.tendsto_example6RationalExpr_sub_seventh_linearPath`, and
  `Papers.arxiv_2303_01185.fourierDedekindSum_example6` in
  `Papers/arxiv_2303_01185/Examples.lean`)**: Restoring the factor $1 / 7$ from Corollary 4 cancels
  the polar part at $z = (1, 1, 1)$ and yields the limit $1 / 7 = s_4(4, 3, 5; 7)$.

## Source & Attribution

- **Title**: *A polynomial time algorithm for calculating Fourier-Dedekind sums*
- **Author(s)**: Guoce Xin, Xinyu Xu
- **Copyright**: Copyright © 2024 Guoce Xin, Xinyu Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.01185 (`arXiv:2303.01185v1` / `arXiv:2303.01185v1`); DOI: https://doi.org/10.1080/10586458.2024.2364264 (*Experimental Mathematics*, 2024).
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint `arXiv:2303.01185v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All Lean declarations in `Papers/arxiv_2303_01185/` are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- **Section 1 & Section 2.1 (`Basic.lean`, `ElliottConstTerm.lean`, `ConstantTerm.lean`)**:
  - Fourier–Dedekind sums $s_n(a_1, \dots, a_d; b)$ for arbitrary $n \in \mathbb{Z}$ (Eq. `\label{FD-defn}`), weight-permutation invariance, periodicity modulo $b$, and dimension-zero closed form.
  - Iterated Hahn–Laurent expansion $\mathrm{RatFunc}(K\llbracket \Gamma \rrbracket) \to K\llbracket \Gamma \times_{\mathrm{lex}} \mathbb{Z} \rrbracket$, valuation positivity "$u_i \lambda^{a_i} < 1$" (`IsSmallElliottFactor`), and Proposition 1 (`\label{p-partialfraction}`, `elliottConstTerm_eq_eval_zero_add_sum_of_pfd`).
  - Definition 2 (`underlineConstTerm`, `underlineConstTerm_eq_sum_eval_zero`), Proposition 3 (`\label{com-F}`, `avg_rootOfUnity_eval_eq_underlineConstTerm_sub`), and Corollary 4 (`tendsto_paramFourierDedekindCT_sub_eq_fourierDedekindSum`).
- **Section 2.2 & Algorithm 5 (`SimplicialCone.lean`, `GeneratingSeries.lean`)**:
  - The vertex $v = (-n / b, 0, \dots, 0)^\top \in \mathbb{R}^{d+1}$, generator matrix $H$, canonical pointed simplicial recession cone (`PointedCone.IsSimplicial` and `TauCeti.Toric.IsSimplicialCone`), translated cone $P = v + \mathrm{cone}(H)$, integer lattice-point characterization $P \cap \mathbb{Z}^{d+1}$, and slack-variable constant term $\widetilde{Q}_z$.
  - Fundamental-parallelepiped rational representations of $\widetilde{Q}_z$ and $Q_z$, the exact lattice-point generating series $\sum_{\alpha \in P \cap \mathbb{Z}^{d+1}} z^\alpha = \widetilde{Q}_z$, Barvinok simple-cone summands `simpleConeTerm`, pole-avoiding moment-curve directions `momentDirection`, and sequential slack-elimination limit theorems for Step 3 of Algorithm 5.
- **Worked Example 6 & Appendix Benchmark (`Examples.lean`)**:
  - Exact five-term rational decomposition `example6RationalExpr` for $s_4(4, 3, 5; 7) = 1 / 7$, its representation as a sum of five `simpleConeTerm` summands, agreement with $Q_z$, univariate and full three-variable punctured-neighborhood limits, negative-index check $s_{-3}(4, 3, 5; 7) = 1 / 7$, formal counterexamples for the omitted factor $1 / 7$ in lines 313 and 325, and the Appendix Maple benchmark $s_{111}(2, 3; 5) = -1 / 5$.

Open Problem 1 in Section 1 quotes Beck and Robins's prose complexity question motivating Algorithm 5; Step 2 of Algorithm 5 delegates short rational cone decomposition of $\widetilde{Q}_z$ to Barvinok's algorithm (Barvinok 1994) as implemented in `LattE` (De Loera et al. 2004), and the Appendix tables report Maple (`LLLCTEuclid`) runtime measurements.

## Module Structure

| Module | Source correspondence (`FDsums4.tex`) | Main declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_01185/Basic.lean` | Section 1, Section 2.1 (`\lambda = 0` specialization) | `rootOfUnity`, `fourierDedekindSum`, `fourierDedekindSum_perm`, `fourierDedekindSum_mod`, `fourierDedekindSum_dim_zero`, `laurentConstTermAtZero`, `elliottConstTerm_of_pfd_all_small` |
| `Papers/arxiv_2303_01185/ElliottConstTerm.lean` | Section 2.1, Proposition 1 | `elliottLaurentHom`, `elliottConstTerm`, `IsSmallElliottFactor`, `isSmallElliottFactor_iff`, `elliottConstTerm_eq_eval_zero_add_sum_of_pfd` |
| `Papers/arxiv_2303_01185/ConstantTerm.lean` | Section 2.1, Definition 2, Proposition 3, Corollary 4 | `underlineConstTerm`, `underlineConstTerm_eq_sum_eval_zero`, `cyclotomicUnderlineCT`, `avg_rootOfUnity_eval_eq_underlineConstTerm_sub`, `paramFourierDedekindCT`, `tendsto_paramFourierDedekindCT_sub_eq_fourierDedekindSum` |
| `Papers/arxiv_2303_01185/SimplicialCone.lean` | Section 2.2 (lines 255–274) | `coneVertex`, `coneGeneratorMatrix`, `coneRecession`, `isSimplicialCone_coneRecession`, `vertexSimplicialCone`, `mem_vertexSimplicialCone_int_iff`, `coneLatticePointsEquiv`, `slackCT`, `slackCT_eq_avg_rootOfUnity` |
| `Papers/arxiv_2303_01185/GeneratingSeries.lean` | Section 2.2 & Algorithm 5 (lines 261–288) | `avg_rootOfUnity_zpow_eq_ite_dvd`, `slackCT_eq_finiteBox_div`, `paramCT_eq_finiteBox_div`, `hasSum_coneLatticePoints_eq_slackCT`, `simpleConeTerm`, `momentDirection_dot_ne_zero`, `tendsto_slackDecomp_iterated_eq_fourierDedekindSum`, `tendsto_paramCT_linearPath_eq_fourierDedekindSum` |
| `Papers/arxiv_2303_01185/Examples.lean` | Section 2.2, Example 6 (lines 291–329); Appendix (`FDsums3Maple1.pdf`) | `example6RationalExpr`, `example6RationalExpr_eq_sum_simpleConeTerm`, `example6RationalExpr_eq_paramCT`, `tendsto_example6RationalExpr_sub_seventh_nhdsWithin`, `fourierDedekindSum_example6`, `fourierDedekindSum_example6_neg`, `example6_unscaled_not_tendsto`, `paramCT_example6_unscaled_not_tendsto`, `fourierDedekindSum_maple1_example` |
| `Papers/arxiv_2303_01185/` | Umbrella module | Public re-export of all six modules |
