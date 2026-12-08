# Log-Concavity of Infinite Product and Infinite Sum Generating Functions (`arXiv:2302.13327v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of the mathematical definitions,
identities, lemmas, main dichotomy theorem, corollaries, and concrete Section 3 computations from
Bernhard Heim and Markus Neuhauser, *Log-Concavity of Infinite Product and Infinite Sum Generating
Functions* (`arXiv:2302.13327v1`, 2023-02-26).

All formalized theorems and counterexamples are proved with zero `sorry`s and depend solely on
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`). Two local upper-bound
discrepancies in Lemmas 2.1 and 2.2 (for `n ≥ 10` with `n ≡ 1 (mod 3)`) and an Abstract prose swap
between `n ≡ 1` and `n ≡ 2 (mod 3)` are formally witnessed and sharply repaired so that Theorem 1.1
and Corollaries 1.2–1.3 hold as stated; see [Formalization Notes](#formalization-notes) for
details. The unproved open conjectures in Section 3 (Challenges 1–3) are formalized faithfully as
named `Prop` definitions, while the proved claims within Challenges 2 and 3
(`E^{q^{\psi_0}} = E^{q^{\psi_1}} = {1}` and `10 ∈ E^{q^{\sigma_5}}`) are proved unconditionally
under standard Lean axioms.

## Source & Attribution

- **Title**: *Log-Concavity of Infinite Product and Infinite Sum Generating Functions*
- **Author(s)**: Bernhard Heim, Markus Neuhauser
- **Copyright**: Copyright © 2023 Bernhard Heim, Markus Neuhauser (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.13327 (`arXiv:2302.13327v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Challenge1FiniteExceptions`, `Challenge1ExplicitSet`, `Challenge2InfinitelyManyPsiTwo`, and `Challenge3InfinitelyManySigma` in `Papers.arxiv_2302_13327` (`CorollariesAndRemarks.lean`), formalizing the open conjectures in Section 3 (Challenges 1–3) as named `Prop` definitions.

## Module Overview

All declarations live in `namespace Papers.arxiv_2302_13327` and are re-exported by
`Papers/arxiv_2302_13327/`.

| Module | Contents | Source Correspondence |
| :--- | :--- | :--- |
| `Defs.lean` | Weight sequences `sigmaSeq` ($\sigma_d$) and `psiSeq` ($\psi_d$), Möbius transform `alphaSeq` ($\alpha$), series `geomGenSeries` ($q^g$) and `expGenSeries` ($p^g$), `eulerFactor`, `exceptionSet` ($E^a$), `compProd`, thresholds `thresholdD`, `thresholdPsi`, `thresholdSigma`. | Abstract, §1 (`ex`, `ge`, `expo`, `geom`), §1.3 (`hauptsatzneu`, `Bedingung`) |
| `GeneratingSeries.lean` | Composition formula (`geomCoeff_eq_sum_posCompositions`, `geomCoeff_eq_sum_composition`), monotonicity (`geomCoeff_mono`), Euler product (`hasProd_expGenSeries_eulerFactor`), specializations to partitions (`expCoeff_sigmaSeq_one`) and plane partitions (`expCoeff_sigmaSeq_two`). | §1, §2 (`eq:p`) |
| `Specializations.lean` | Rational generating series identities (`geomGenSeries_psiSeq_zero`, `geomGenSeries_psiSeq_one`), $q^{\psi_0}(n) = 2^{n-1} \le 2^n$, $q^{\psi_1}(n) = F_{2n} = U_{n-1}(3/2)$ and its radius of convergence $(3 - \sqrt{5})/2$, Binet bounds, $q^{\sigma_0}(n) \le r^{-n}$ for $0 < r < (3 - \sqrt{5})/2$ and $q^{\sigma_0}(n) \le 3^n$, growth condition for $\psi_d$ and $\sigma_d$. | §1.2, §1.3 (`Bedingung`) |
| `CompositionMaxProd.lean` | Lemma 2.1 exact maximum products (`lemma_2_1_max_mod_*`), maximizer counts $S(n)$ (`card_filter_posCompositions_prod_eq_maxPartProduct_mod_*`), submaximal bounds $Z(n)$, counterexamples `erratum_lemma2_1_at_ten` / `erratum_lemma2_1_mod_one_ge_ten` / `not_lemma_2_1_second_max_mod_one`, sharp repair `prod_le_thirtyTwo_mul_three_pow_of_mod_one`, product splitting bounds. | §2.1 (Lemma 2.1, proof of Lemma 2.2) |
| `GeometricBounds.lean` | Lemma 2.2 coarse and refined estimates on $q^{g_d}(n)$, counterexamples `erratum_lemma2_2_at_ten` / `erratum_lemma2_2_mod_one_ge_ten` / `not_lemma_2_2_refined_mod_one`, sharp repair `geomCoeff_mod_one_ge_ten_le_refined`. | §2.1 (Lemma 2.2, `abschaetzungenallgemein`) |
| `MainTheorem.lean` | Automatic bound `r_lt_one_of_geomCoeff_bound` ($r < 1$ via $r^2 \le 1/2$) and Theorem 1.1 (`hauptsatzneu_isStrictLogConcaveAt_of_mod_ne_one`, `hauptsatzneu_div_lt_one_iff`, `hauptsatzneu_mem_exceptionSet_iff`, `hauptsatzneu_isLogConcaveAt_iff`). | §1.3 (`hauptsatzneu`), §2.2 |
| `CorollariesAndRemarks.lean` | Corollaries 1.2 & 1.3 (`corollary_1_2_*`, `corollary_1_3_*`, `corollary_1_3_of_lt_radius`), convergence radius remark (`one_third_lt_three_sub_sqrt_five_div_two`, `three_sub_sqrt_five_div_two_root`), Abstract discrepancy witnesses (`erratum_abstract_mod_two_*`, `erratum_abstract_mod_one_*`), §3 $n = 2$ identity & exception-freeness, Challenge 2 exact sets $E^{q^{\psi_0}} = E^{q^{\psi_1}} = \{1\}$, Challenge 3 witness $10 \in E^{q^{\sigma_5}}$, open challenge predicates (`Challenge1FiniteExceptions`, `Challenge1ExplicitSet`, `Challenge2InfinitelyManyPsiTwo`, `Challenge3InfinitelyManySigma`), and joint non-vacuity theorems (`hauptsatzneu_joint_nonvacuity`, `hauptsatzneu_psiSeq_joint_nonvacuity`). | Abstract, §1.3 (Corollaries 1.2–1.3), §3 (Final Remarks, Challenges 1–3) |

## Formalization Notes

Three minor, locally repairable statement discrepancies in `main.tex` (`arXiv:2302.13327v1`, 2023-02-26) were identified and addressed during formalization; all downstream main theorems (`hauptsatzneu_*`, `corollary_1_2_*`, `corollary_1_3_*`) hold unconditionally as stated under standard Lean axioms:

1. **Lemma 2.1 — Second-largest composition product for $n \ge 10$, $n \equiv 1 \pmod 3$ (`main.tex:818-827`, `arXiv:2302.13327v1`):**
   - **Compiled statement:** Claims that for $n \ge 6$ with $n \not\equiv 2 \pmod 3$, the second-largest product $m_1 \cdots m_k$ of a positive composition $m_1 + \dots + m_k = n$ is $8 \cdot 3^{(n - 6)/3}$ when $n \equiv 0 \pmod 3$ and $10 \cdot 3^{(n - 7)/3}$ when $n \equiv 1 \pmod 3$ (with value $3$ at $n = 4$).
   - **Resolution:** The value $10$ holds at $n = 7$ (attained by $5 + 2$, formalized in `Papers.arxiv_2302_13327.prod_le_ten_of_seven` and `Papers.arxiv_2302_13327.exists_mem_posCompositions_seven_prod_eq_ten`), but for every $n \ge 10$ with $n \equiv 1 \pmod 3$, the composition $[2, 2, 2, 2, 2]$ followed by $(n - 10)/3$ copies of $3$ sums to $n$ and has product $32 \cdot 3^{(n - 10)/3} > 30 \cdot 3^{(n - 10)/3} = 10 \cdot 3^{(n - 7)/3}$, strictly below the maximum $4 \cdot 3^{(n - 4)/3} = 36 \cdot 3^{(n - 10)/3}$ (at $n = 10$, $[2, 2, 2, 2, 2]$ gives $32 > 30$). Formalized via counterexamples `Papers.arxiv_2302_13327.erratum_lemma2_1_at_ten`, `Papers.arxiv_2302_13327.erratum_lemma2_1_mod_one_ge_ten`, `Papers.arxiv_2302_13327.erratum_lemma2_1_composition_mod_one_ge_ten`, and `Papers.arxiv_2302_13327.not_lemma_2_1_second_max_mod_one`, together with the sharp repaired upper bound and attainment witness `Papers.arxiv_2302_13327.prod_le_thirtyTwo_mul_three_pow_of_mod_one` and `Papers.arxiv_2302_13327.exists_mem_posCompositions_prod_eq_thirtyTwo_mul_three_pow`.

2. **Lemma 2.2 — Refined upper bound for $n \ge 10$, $n \equiv 1 \pmod 3$ (`main.tex:863-869`, `arXiv:2302.13327v1`):**
   - **Compiled statement:** Inherits $10 \cdot 3^{(n - 7)/3}$ from Lemma 2.1 to state $q_d(n) \le (4 \cdot 3^{(n - 4)/3})^d \frac{(n - 1)(n + 8)}{18} + (10 \cdot 3^{(n - 7)/3})^d q_0(n)$ for all $n \ge 6$ with $n \equiv 1 \pmod 3$.
   - **Resolution:** Holds at $n = 7$ (`Papers.arxiv_2302_13327.geomCoeff_seven_le_refined`), but fails for $g_d = \psi_d$ at $n = 10, d = 108$ ($32^{108} > 30^{108} \cdot 512$, `Papers.arxiv_2302_13327.erratum_lemma2_2_at_ten`) and for every $n \ge 10$ with $n \equiv 1 \pmod 3$ at $d = 11n$ ($32^{11n} > 30^{11n} \cdot 2^{n-1}$, `Papers.arxiv_2302_13327.erratum_lemma2_2_mod_one_ge_ten`, `Papers.arxiv_2302_13327.not_lemma_2_2_refined_mod_one`). The sharp repair replaces $(10 \cdot 3^{(n - 7)/3})^d$ with $(32 \cdot 3^{(n - 10)/3})^d$ (`Papers.arxiv_2302_13327.geomCoeff_mod_one_ge_ten_le_refined`). In the proof of Theorem 1.1 (`\label{hauptsatzneu}`, `main.tex:1029-1050`) for $n \equiv 2 \pmod 3$, $n \ge 11$, replacing $(5/6)^d$ with $(8/9)^d$ yields $(8/9)^d r^{1-n} = ((8/9)^d r^{-n-1}) r^2 < (1/2)(1/2) = 1/4 < 4/9$ using the automatic bound $r^2 \le 1/2$ (`Papers.arxiv_2302_13327.r_lt_one_of_geomCoeff_bound`), so Theorem 1.1 and Corollaries 1.2–1.3 hold intact.

3. **Abstract prose swap between $n \equiv 1 \pmod 3$ and $n \equiv 2 \pmod 3$ (`main.tex:163-165`, `arXiv:2302.13327v1`):**
   - **Compiled statement:** States that for $n \ge 3$, "The coefficients are not log-concave for almost all $d$ in both cases, if $n \equiv 2 \pmod 3$. Let $n \equiv 1 \pmod 3$. Then the log-concave property flips for almost all $d$."
   - **Resolution:** In Section 1.1 (`main.tex:410-414`), Theorem 1.1 (`main.tex:567`), and Corollaries 1.2–1.3 (`main.tex:624-635`, `722-735`), $n \equiv 2 \pmod 3$ is the residue class that flips from non-log-concave in the exponential case to log-concave in the geometric case for $d > D^g(n)$ (`Papers.arxiv_2302_13327.erratum_abstract_mod_two_psi`, `Papers.arxiv_2302_13327.erratum_abstract_mod_two_sigma`), whereas $n \equiv 1 \pmod 3$ fails log-concavity in both cases for sufficiently large $d$ (`Papers.arxiv_2302_13327.erratum_abstract_mod_one_psi`, `Papers.arxiv_2302_13327.erratum_abstract_mod_one_sigma`).

4. **Redundant hypothesis $r \le 1$ in Theorem 1.1 (`main.tex:505-510`, `arXiv:2302.13327v1`):**
   - In Theorem 1.1, $r \le 1$ is automatically implied ($r < 1$, in fact $r^2 \le 1/2$) by $r > 0$, $g_d(1) = 1$, the growth condition, and $q^{g_0}(2) \le r^{-2}$ since $q^{g_0}(2) \ge 2$ (`Papers.arxiv_2302_13327.r_lt_one_of_geomCoeff_bound`). The formalized Theorem 1.1 declarations in `MainTheorem.lean` omit the redundant `r ≤ 1` binder and are therefore strictly more general.

## Verification

Build the full formalization from the repository root:

```bash
lake build
```
