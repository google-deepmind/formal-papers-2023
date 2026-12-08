# Regularity of Powers of Path Ideals of Line Graphs (`arXiv:2305.00670`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Jiawen Shan and Dancheng Lu
- **Title**: *Regularity of powers of path ideals of line graphs*
- **Source**: `main.tex` (`arXiv:2305.00670v3`; published version DOI `10.1080/00927872.2024.2367170`)
- **Formalization scope**: Complete, `sorry`-free formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) covering every definition, lemma, proposition, theorem, corollary, and remark in the compiled source (`lines 105–373`, stopping at `\end{document}`). All prerequisites—including Herzog–Hibi's linear-quotients Betti theorem, Lu's quasi-linearity criterion, Hoa–Tam's splitting regularity lemmas, Alilooee–Faridi's base-case regularity formula for `I_t(L_n)`, and Bălănescu–Cimpoeaș's power-colon identity—are proved unconditionally under standard Lean axioms, and every declaration in `Papers/arxiv_2305_00670/` lives strictly inside `namespace Papers.arxiv_2305_00670`.

## Carriers and Conventions

- The $n$-vertex line graph $L_n$ (`main.tex:119-136`) is modeled on the canonical `Mathlib` carrier `SimpleGraph.pathGraph n` with vertex set `Fin n` (0-indexed: source variable $x_i$ for $1 \le i \le n$ corresponds to `MvPolynomial.X ⟨i - 1, ...⟩`, and the $t$-path generator $u_k = x_k \cdots x_{k+t-1}$ for $1 \le k \le n - t + 1$ corresponds to `SimpleGraph.pathSegmentMonomial R ht ⟨k - 1, ...⟩`).
- The $t$-path ideal $I_t(L_n)$ is modeled on `SimpleGraph.pathIdeal R t` in `MvPolynomial (Fin n) R` (from `PaperLib.RingTheory.StanleyReisner.PathIdeal`), equipped with the standard internal `ℤ`-grading `TauCeti.mvPolynomialGrade (Fin n) K`, graded Betti numbers `TauCeti.polyBetti`, total Betti numbers `TauCeti.totalBetti`, Castelnuovo–Mumford regularity `TauCeti.polyReg`, and projective dimension `TauCeti.polyPd`.
- Weak compositions are modeled via `Finset.CountingToolbox.weakCompositions` (from `PaperLib.Data.Finset.CountingToolbox.FilterIntervals`), and linear resolutions, linear quotients, and quasi-linearity via `TauCeti.IsLinearResolution`, `MvPolynomial.HasLinearQuotients`, and `MvPolynomial.IsQuasiLinear` (from `PaperLib.RingTheory.GradedResolution.LinearQuotients`).
- The piecewise function $\Gamma(n, t)$ (`Papers.arxiv_2305_00670.pathIdealGamma`) is valued in `ℤ` so that $t - 1$ retains its exact integer value even at $t = 0$ ($\Gamma(n, 0) = -(n + 1)$).

## Module Overview

| Module | Contents |
| :--- | :--- |
| [Papers/arxiv_2305_00670/](Papers/arxiv_2305_00670/) | Umbrella module re-exporting all components |
| [Papers/arxiv_2305_00670/Defs.lean](Papers/arxiv_2305_00670/Defs.lean) | Shared definitions: `lineGraph`, `linePathIdeal`, `pathSegmentGen`, `pathSegmentPowExp`, `pathIdealGamma`, `monomialIdealSupport`, `pathPowOrderEnum`, `pathPowColonVars`, and `pathIdealAddSuffix` |
| [Papers/arxiv_2305_00670/LinePathIdeal.lean](Papers/arxiv_2305_00670/LinePathIdeal.lean) | Stars and bars (Equation `(1.1)`), segment-power exponents and injectivity (Lemma 2.1), minimal generator count `(s + n - t).choose s`, and Fact `(⋄)` prefix degrees |
| [Papers/arxiv_2305_00670/GammaAndSplitting.lean](Papers/arxiv_2305_00670/GammaAndSplitting.lean) | $\Gamma(n, t)$ arithmetic identities (Lemma 3.2), monomial-ideal support API, and short-exact-sequence / disjoint-support regularity laws (Lemmas 3.3 and 3.4) |
| [Papers/arxiv_2305_00670/BaseCaseAndPowerColon.lean](Papers/arxiv_2305_00670/BaseCaseAndPowerColon.lean) | Unconditional base-case regularity `polyReg (R / I_t(L_n)) = Γ(n, t)` (Lemma 3.1) and power-colon identity `(I_t(L_n)^s) : u_{n-t+1} = I_t(L_n)^{s-1}` (Lemma 3.5) |
| [Papers/arxiv_2305_00670/LinearQuotientsAndResolution.lean](Papers/arxiv_2305_00670/LinearQuotientsAndResolution.lean) | Equigenerated implication chain, descending-lex linear quotients (`t ≤ n ≤ 2 * t`), failure of quasi-linearity (`2 * t < n`), Theorem 2.2, and base-field independence |
| [Papers/arxiv_2305_00670/LinearRegimeBettiAndPd.lean](Papers/arxiv_2305_00670/LinearRegimeBettiAndPd.lean) | Regularity `t * s - 1` (Corollary 2.3), together with graded/total Betti numbers and projective dimension (`min (n - t + 1) (s + 1)`) (Corollary 2.4) |
| [Papers/arxiv_2305_00670/SuffixIdealColons.lean](Papers/arxiv_2305_00670/SuffixIdealColons.lean) | Principal-monomial colon distributivity over ideal joins, injective variable renaming, and three-summand colon decomposition of `pathIdealAddSuffix` |
| [Papers/arxiv_2305_00670/PowersRegularity.lean](Papers/arxiv_2305_00670/PowersRegularity.lean) | Main regularity theorem `polyReg (R / I_t(L_n)^s) = Γ(n, t) + t * (s - 1)` (Theorem 3.6) and suffix-adjoined regularity (Remark 3.7) |
| [Papers/arxiv_2305_00670/IntendedDomainWitnesses.lean](Papers/arxiv_2305_00670/IntendedDomainWitnesses.lean) | Joint intended-domain non-vacuity witnesses over `ℚ` in both parameter regimes (`2 ≤ t ≤ n ≤ 2 * t` and `2 * t + 1 ≤ n`) |
| [Papers/arxiv_2305_00670/ErrataAndWitnesses.lean](Papers/arxiv_2305_00670/ErrataAndWitnesses.lean) | First-generator Betti split, `i = 0` counterexample on `I_2(L_3)`, non-principal monomial colon counterexample, and Section 3 sharpness/inductive-step witnesses |

## Source-to-Lean Correspondence

All paper-level declarations below live in `namespace Papers.arxiv_2305_00670`:

| Compiled Source (`main.tex`) | Lean Declaration(s) | Notes |
| :--- | :--- | :--- |
| Lines 115–140: $L_n$, $I_t(G)$, and $I_t(L_n)$ | `SimpleGraph.pathGraph`, `SimpleGraph.pathIdeal`, `lineGraph`, `linePathIdeal`, `pathSegmentGen`, `linePathIdeal_eq_span` | Arbitrary simple graphs and path graphs `SimpleGraph.pathGraph n` |
| Lines 147–150: Quasi-linearity and linear-resolution implication chain | `equigeneratedMonomialIdeal_implications`, `tfae_pathIdeal_pathGraph_pow_field` | Proved unconditionally under standard Lean axioms |
| Eq. (1.1) (lines 154–156): Stars and bars | `weakCompositions_zero_right`, `weakCompositions_one_left`, `card_weakCompositions`, `card_weakCompositions_eq_choose` | Holds for all `1 ≤ k`, `s : ℕ` |
| Lemma 2.1 (lines 160–168): Generator uniqueness and count | `pathSegmentPowExp_injective`, `prod_pathSegmentMonomial_pow_eq_iff`, `card_minimalMonomialFinset_pathIdeal_pathGraph_pow`, `minimalMonomialGenerators_pathIdeal_pathGraph_pow` | Minimal basis cardinality `(s + n - t).choose s` |
| Theorem 2.2 (lines 174–216): 7-way characterization | `hasLinearQuotientsSeq_pathIdeal_pathGraph_pow`, `not_isQuasiLinear_pathIdeal_pathGraph_pow_of_lt`, `tfae_pathIdeal_pathGraph_linearResolution` | Standing `2 ≤ t ≤ n`; base-field independence in `tfae_pathIdeal_pathGraph_pow_field` |
| Corollary 2.3 (lines 220–222): Regularity `ts - 1` when `t ≤ n ≤ 2t` | `polyReg_quotient_pathIdeal_pathGraph_pow_of_le_two_mul`, `polyReg_ofIdealObj_pathIdeal_pathGraph_pow_of_le_two_mul` | Valid for all `1 ≤ t ≤ n ≤ 2 * t`, `1 ≤ s` |
| Lines 226 & 236: Herzog–Hibi Betti index range | `totalBetti_ofIdealObj_split_first_of_hasLinearQuotientsSeq`, `counterexample_betti_zero_pathGraph_three_two_rat` | Missing `j = 1` / `k = 0` term at `i = 0` documented in `## Formalization Notes` |
| Corollary 2.4 (lines 227–238): Closed-form Betti numbers & `pd` | `totalBetti_and_polyBetti_pathIdeal_pathGraph_pow`, `polyPd_quotient_pathIdeal_pathGraph_pow`, `polyPd_ofIdealObj_pathIdeal_pathGraph_pow` | Holds for all `i : ℕ`, `1 ≤ t ≤ n ≤ 2 * t`, `1 ≤ s` |
| Lines 249–255: $\Gamma(n, t)$ | `pathIdealGamma`, `pathIdealGamma_eq_div` | Valued in `ℤ` (`ℕ × ℕ → ℤ`) |
| Lemma 3.1 (lines 258–264): Base case `reg(R / I_t(L_n)) = Γ(n, t)` | `polyReg_quotient_pathIdeal_pathGraph`, `polyReg_quotient_pathIdeal_pathGraph_of_eq_add`, `polyReg_quotient_pathIdeal_pathGraph_eq_zero_of_lt_or_one` | Holds for all `n, p, d : ℕ`, `1 ≤ t`, `d ≤ t` (matching `0 ≤ d ≤ t` and line 264) |
| Lemma 3.2 (lines 265–294): Arithmetic properties of $\Gamma(n, t)$ | `pathIdealGamma_sub_sub_one`, `pathIdealGamma_add_le_add_add_one` | `(1)` for `t + 1 ≤ n`; `(2)` generalized to all `a, b, t : ℕ` |
| Lemma 3.3 (lines 297–302): SES regularity equalities | `ses_regularity_one`, `ses_regularity_two`, `ses_regularity_three` | Wraps `TauCeti.polyReg_X₂_eq_max_of_ne` et al. |
| Lemma 3.4 (lines 304–311): Disjoint-variable splitting | `disjoint_vars_sum_regularity`, `disjoint_vars_mul_regularity`, `polyReg_quotientIdealObj_sup_of_disjoint_monomialIdealSupport` | Properness `I₁ ≠ ⊤, I₂ ≠ ⊤` explicit in `disjoint_vars_mul_regularity` |
| Lemma 3.5 (lines 313–315): Power-colon identity | `colon_pow_pathIdeal_pathGraph_last` | Generalized to all `1 ≤ s` over any `[CommSemiring R]` |
| Theorem 3.6 (lines 319–365): Regularity of `I_t(L_n)^s` | `polyReg_quotient_pathIdeal_pathGraph_pow`, `polyReg_pathIdeal_pathGraph_pow` | Exact formula `pathIdealGamma n t + t * (s - 1)` for `2 ≤ t ≤ n`, `1 ≤ s` |
| Remark 3.7 (lines 368–372): Regularity of `(I_t(L_n)^s, u_{n-t+1}, ..., u_j)` | `polyReg_quotient_pathIdealAddSuffix`, `polyReg_quotient_pathIdealAddSuffix_sub_one` | Holds for all `1 ≤ s` and `2 ≤ j ≤ n - t + 1` |

## Formalization Notes

All main theorems, lemmas, and corollaries of `main.tex` (`arXiv:2305.00670v3`) hold as stated and are proved unconditionally under standard Lean axioms. Three minor expository/proof-step discrepancies in the prose and intermediate displays of `main.tex` were verified via concrete counterexamples and given sharp repairs:

1. **Missing `j = 1` / `k = 0` term at `i = 0` in Herzog–Hibi Betti-summation displays (`main.tex:226,236`, `arXiv:2305.00670v3`)**:
   - On line 226, quoting Herzog–Hibi (`[HH11, Corollary 8.2.2]`) for an equigenerated monomial ideal $I = (f_1, \dots, f_p)$ with linear quotients where $(f_1, \dots, f_{j-1}) : f_j$ is generated by $r_j$ variables for $j = 2, \dots, p$, the text writes $\beta_i(I) = \sum_{j=2}^p \binom{r_j}{i}$ without restricting to $i \ge 1$. On line 236, inside the proof of Corollary 2.4, it correspondingly writes $\beta_i(I^s) = \sum_{j=1}^{q-1} \binom{r_j}{i} = \sum_{k=i}^{n-t} S_k \binom{k}{i}$ with $S_k$ defined only for $1 \le k \le n - t$ (omitting the first generator in the quotient order, $\alpha_q = u_1^s$, which has $r_q = 0$).
   - For $i \ge 1$, $\binom{0}{i} = 0$ so the omitted term vanishes (`Papers.arxiv_2305_00670.totalBetti_ofIdealObj_eq_tail_sum_of_pos`). At $i = 0$, $\binom{0}{0} = 1$, so omitting the initial generator undercounts $\beta_0$ by $1$ (`Papers.arxiv_2305_00670.totalBetti_ofIdealObj_zero_ne_tail_sum`), as witnessed on $I_2(L_3) \subset \mathbb{Q}[x_0, x_1, x_2]$ where $\beta_0(I_2(L_3)) = 2 \neq 1$ (`Papers.arxiv_2305_00670.counterexample_betti_zero_pathGraph_three_two_rat`). The stated conclusion of Corollary 2.4 (`main.tex:228`) includes the $k = 0$ term and holds for all $i \ge 0$ (`Papers.arxiv_2305_00670.totalBetti_and_polyBetti_pathIdeal_pathGraph_pow`, via the sharp initial-generator decomposition `Papers.arxiv_2305_00670.totalBetti_ofIdealObj_split_first_of_hasLinearQuotientsSeq`).

2. **General monomial-ideal colon distributivity (`main.tex:317`, `arXiv:2305.00670v3`)**:
   - Line 317 states in general prose: *"Let $I, J$ and $K$ be monomial ideals. It is known that $(I + J) : K = I : K + J : K$."* When $K$ is non-principal, $(I + J) : K$ can strictly contain $(I : K) + (J : K)$: in $\mathbb{Q}[x_0, x_1]$, taking $I = (x_0^2)$, $J = (x_1^2)$, and $K = (x_0, x_1)$ gives $x_0 x_1 \in (I + J) : K$ whereas $(I : K) + (J : K) \subseteq I + J$ (`Papers.arxiv_2305_00670.exists_isMonomialIdeal_sup_colon_ne`).
   - Sharp repair: restrict to principal monomial divisors $K = (u)$ (`Papers.arxiv_2305_00670.isMonomialIdeal_sup_colon_singleton_monomial`), which holds over every commutative semiring and covers every application in Theorem 3.6 (`main.tex:337-340`).

3. **Typographical slip in the inductive regularity step (`main.tex:362`, `arXiv:2305.00670v3`)**:
   - Line 362 writes $\mathrm{reg}\, (R / B_{n-t-1})[-t] \le \Gamma(s, t) + t(s - 1) = \mathrm{reg}\, (R / A_{n-t-1})$, writing $\Gamma(s, t)$ instead of $\Gamma(n, t)$ (whereas lines 361 and 363 have $\Gamma(n, t) + t(s - 1)$). At $n = 7, t = 2, s = 2$ ($j = n - t - 1 = 4$), `Papers.arxiv_2305_00670.witness_pathIdealGamma_seven_two_step` proves $\mathrm{reg}\, (R / B_4)[-2] = 4 = \mathrm{reg}\, (R / A_4)$ while $\Gamma(2, 2) + 2(2 - 1) = 3 < 4$. Using $\Gamma(n, t) + t(s - 1)$ completes the induction in `Papers.arxiv_2305_00670.polyReg_quotient_pathIdeal_pathGraph_pow`.

## Source & Attribution

- **Title**: *Regularity of powers of path ideals of line graphs*
- **Author(s)**: Jiawen Shan, Dancheng Lu
- **Copyright**: Copyright © 2024 Jiawen Shan, Dancheng Lu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00670 (`arXiv:2305.00670v3`); DOI: https://doi.org/10.1080/00927872.2024.2367170; Communications in Algebra
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
