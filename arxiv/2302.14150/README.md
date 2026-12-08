# Decoupling Maximal Inequalities (`arXiv:2302.14150`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Decoupling Maximal Inequalities** by Aryeh Kontorovich (`arXiv:2302.14150`).

## Source & Attribution

- **Title**: *Decoupling Maximal Inequalities*
- **Author**: Aryeh Kontorovich
- **Copyright**: Copyright © 2023–2024 Aryeh Kontorovich (retained under the source license)
- **Source**: https://arxiv.org/abs/2302.14150 (`arXiv:2302.14150v3`, staged `main.tex` revision including Section 0 *Prolegomenon*, Sections 1–4, and Propositions 1–5)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — canonical deed: https://creativecommons.org/licenses/by/4.0/ ; legal code: https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original paper is licensed without warranties of any kind, as set forth in Section 5 (*Disclaimer of Warranties and Limitation of Liability*) of the `CC BY 4.0` legal code (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2302_14150/` and `Papers/arxiv-2302.14150/*.lean`) and companion documentation (`README.md`) are an AI-generated formalization adapted from the source preprint, translating its definitions, propositions, proofs, and sharpness constructions into machine-checked Lean 4. No endorsement by, or affiliation with, the original author or copyright holder is implied.

## Mathematical Scope

Every theorem, proposition, dependence relaxation, and sharpness construction in the compiled `main.tex` source is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom pillars and no unproven conjecture hypotheses:

- Note that `main.tex` sets `\setcounter{section}{-1}` at line 288, so the compiled sections are Section 0 (*Prolegomenon*), Section 1 (*Motivation*), Section 2 (*The Bernoulli case*), Section 3 (*Positive real case*), and Section 4 (*Back to Bernoulli: beyond negative covariance*). Sections 0 and 1 provide bibliographic context and motivation and contain no standalone mathematical theorems.
- In Section 2 (`main.tex`, lines 584–609), the author conjectures that the optimal universal constant in Proposition 2 is $\frac{\mathrm{e}}{2(\mathrm{e} - 1)}$ and constructs an explicit pairwise-independent weight-$0$/$2$ Bernoulli family achieving this asymptotic ratio as $n \to \infty$. As in the paper, the conjecture itself is an open remark rather than an assumed hypothesis; the extremal family, its pairwise independence, its non-mutual independence for $n \ge 3$, its exact distribution, and its asymptotic limit $\frac{\mathrm{e}}{2(\mathrm{e} - 1)}$ refuting any larger universal lower constant are proved unconditionally in `BernoulliSharpness.lean`.

## Section-to-Module Mapping

| Source section (`main.tex`) | Module | Formalized results |
| :--- | :--- | :--- |
| Section 2: *The Bernoulli case* (Propositions 1 & 2, second-moment identity, and negative pairwise covariance relaxation; lines 325–582, 631–638) | `Papers/arxiv-2302.14150/BernoulliDecoupling.lean` | Bernoulli moment and max-to-sum expectation identities; Pinelis upper decoupling with constant $\mathrm{e} / (\mathrm{e} - 1)$ (`measureReal_sum_pos_le_exp_div_sub_one_mul`, `integral_finsetSup'_le_exp_div_sub_one_mul_of_hasLaw_bernoulliMeasure`); Berend's polynomial factorization (`berend_poly_nonneg`); pairwise-independent second-moment identity (`integral_sq_sum_eq_of_pairwise_indepFun_bernoulliMeasure`); factor-$1/2$ lower decoupling under pairwise independence (`half_mul_measureReal_sum_pos_le_of_pairwise_indepFun`), $2$-tuplewise independence, and negative pairwise covariance (`half_mul_measureReal_sum_pos_le_of_integral_mul_le`, `half_mul_measureReal_sum_pos_le_of_covariance_nonpos`). |
| Section 2: *Sharpness, dimension barrier, and extremal families* (lines 388–395, 409–448, 584–609) | `Papers/arxiv-2302.14150/BernoulliSharpness.lean` | Mutually exclusive `Ber(1, 0, 1 / n)` family (`pinelisExtremalMeasure`, `pinelisExtremalVar`) proving optimality of $\mathrm{e} / (\mathrm{e} - 1)$ (`exists_bernoulli_gt_mul_of_lt_exp_div_sub_one`); comonotone `Ber(1, 0, ε)` family with ratio $(1 - (1 - \varepsilon)^n) / \varepsilon \to n$ as $\varepsilon \to 0^+$ (`tendsto_comonotone_indep_ratio`, `not_exists_pos_dimFree_bernoulli_lower_bound`); universal factor-$|\iota|$ upper bound (`integral_finsetSup'_le_card_mul_of_integral_eq`, `measureReal_sum_pos_le_card_mul_of_hasLaw_bernoulliMeasure`); Kontorovich's weight-$0$/$2$ pairwise-independent family (`kontorovichPairwiseMeasure`, `pairwise_indepFun_kontorovichPairwiseVar`, `tendsto_kontorovichPairwise_ratio`, `exists_pairwise_bernoulli_lt_mul_of_gt_half_exp_div_sub_one`). |
| Section 3: *Positive real case* (Propositions 3 & 4, and upper-orthant relaxation; lines 640–750) | `Papers/arxiv-2302.14150/PositiveReal.lean` | Finite-maximum integrability and Bochner layer-cake tail representation (`integrableOn_Ioi_measureReal_gt`, `integral_finsetSup'_eq_setIntegral_measureReal_gt`); upper decoupling with constant $\mathrm{e} / (\mathrm{e} - 1)$ for nonnegative integrable families (`integral_finsetSup'_le_exp_div_sub_one_mul`); factor-$1/2$ lower decoupling under pairwise independence (`half_mul_integral_finsetSup'_le_of_pairwise_indepFun`), diagonal negative upper orthant dependence $P(X_i > t, X_j > t) \le P(X_i > t) P(X_j > t)$ for $t > 0$ (`half_mul_integral_finsetSup'_le_of_measureReal_gt_inter_le`), full pairwise negative upper orthant dependence (`half_mul_integral_finsetSup'_le_of_negUpperOrthant`), and negative association (`half_mul_integral_finsetSup'_le_of_isNegAssociated`); $4$-atom strict-weakness witness (`exists_diagNegUpperOrthant_not_negUpperOrthant_witness`) and multi-valued non-Bernoulli witness (`exists_pairwise_not_iIndepFun_posReal_decoupling_witness`). |
| Section 4: *Back to Bernoulli: beyond negative covariance* (Proposition 5; lines 751–829) | `Papers/arxiv-2302.14150/BernoulliDecoupling.lean` | Positive pairwise covariance defect $\eta_{ij} = (\mathbb{E}[X_i X_j] - p_i p_j)_+$ (`posPairCov`), quadratic scale $B = S + S^2$ (`bernoulliQuadScale`), total defect $H = \sum_{i, j} \eta_{ij}$ (`posPairCovSum`), general second-moment bound (`integral_sq_sum_le_bernoulliQuadScale_add_posPairCovSum`), ratio attenuation (`div_add_ge_mul_one_sub_div_of_div_ge`), Proposition 5 (`half_mul_one_sub_div_mul_measureReal_sum_pos_le`, `half_mul_bernoulliQuadScale_mul_measureReal_sum_pos_le`), linear-regime $H \le \kappa B$ corollary (`inv_two_mul_one_add_mul_measureReal_sum_pos_le`), and positive-covariance witness (`exists_posPairCovSum_pos_bernoulli_decoupling_witness`). |

## Formalization Notes

None.

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2302_14150'
```
