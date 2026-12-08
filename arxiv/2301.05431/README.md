# Formalization of *An elementary approach to the generalized Ramanujan-Nagell equation* (`arXiv:2301.05431`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Elif Kızıldere Mutlu, Maohua Le, and Gökhan Soydan, *An elementary approach to the generalized Ramanujan-Nagell equation* (`arXiv:2301.05431`, `main.tex`). All statements and proofs—covering Lemmas 2.1–2.5, Theorems 1.1–1.3, the asymptotic-density criterion, and the Section 4 application for $k = 736$—are verified strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalization notes for `main.tex` (`arXiv:2301.05431`), documenting three discrepancies observed during verification. Every counterexample, repair, and downstream theorem below is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Class-Number Convention and Quantifier Scope in `lem.2.5`, `theo.1.3`, and Section 4

- **Source locations**: `main.tex:108,310,326-347,439` (, , `arXiv:2301.05431`).
- **Note**:
  1. The preprint defines $h(4D)$ (`main.tex:108,310`) as "the class number of binary quadratic primitive forms with discriminant $4D$" without distinguishing proper ($\mathrm{SL}_2(\mathbb{Z})$) equivalence (`properClassNumber`, `h^+(4D)`) from wide Picard / $\mathrm{GL}_2(\mathbb{Z})$ equivalence (`wideClassNumber`, $|\mathrm{Pic}(\mathcal{O}_{4D})|$), while Section 4 (`main.tex:439`) cites $h(4 \times 736) = 4$. In fact, `wideClassNumber 736 = 4` whereas `properClassNumber 736 = 8` (since $\mathbb{Z}[\sqrt{736}]$ has no element of norm $-1$). Under `wideClassNumber`, Lemma 2.5 fails: at $D = 3, K = 11$, all standing and local hypotheses hold (`13^2 - 3 \cdot 4^2 = 11^2`, $\gcd(13, 4) = 1$) and `wideClassNumber 3 = 1`, yet $X_1^2 - 3 Y_1^2 = 11$ has no integer solution.
  2. The phrasing of `lem.2.5` (`main.tex:331-340`) leaves open whether $(X_1, Y_1, Z_1)$ depends on $(X, Y, Z)$ or is fixed globally for all primitive solutions. When $K$ is composite, even with `properClassNumber D = 1`, a single base $(X_1, Y_1, Z_1)$ need not represent all solutions: at $D = 2, K = 119$, both $(13, 5, 1)$ and $(11, 1, 1)$ solve $X^2 - 2Y^2 = 119^1$, yet no single base represents both.
- **Formalized witnesses & repair**:
  - `Papers.arxiv_2301_05431.wideClassNumber_three` (`= 1`) and `Papers.arxiv_2301_05431.lemma2_5_wide_counterexample` (`ExponentialPell.lean`) refute the `wideClassNumber` reading at $D = 3, K = 11$.
  - `Papers.arxiv_2301_05431.lemma2_5_single_class_counterexample` (`ExponentialPell.lean`) refutes the shared-base quantifier reading at $D = 2, K = 119$.
  - `Papers.arxiv_2301_05431.wideClassNumber_736` (`= 4`) and `Papers.arxiv_2301_05431.properClassNumber_736` (`= 8`) (`Application736.lean`) record both class numbers at $D = 736$.
  - Under the per-solution formulation with `properClassNumber D`, `lemma2_5` (`ExponentialPell.lean`) and `theorem1_3` (`MainTheorems.lean`) hold unconditionally. In Section 4 (`k = 736`, $y \in \{3, 5\}$), $Z_1 \mid 8$ and $Z_1 \mid y$ still force $Z_1 = 1$, preserving `eq4_1_no_sol`, `eq4_2_no_sol`, and `not_isSol_736`.

### 2. Reported `m(2G(t) - R(t))` Thresholds in `lem.2.3` Items `(i)`, `(iv)`, `(v)`, `(vii)`

- **Source locations**: `main.tex:239,245,247,251` (, equations , , , , `arXiv:2301.05431`).
- **Note**: For items `(i)`, `(iv)`, `(v)`, and `(vii)` in the proof of Lemma 2.3, the paper reports $m(2G(t) - R(t)) = 1$, where $m(P)$ (`main.tex:127-130`) is the least positive integer $m$ such that $P(t) > 0$ for all integers $t \ge m$. Evaluating at $t = 2$ gives $(2G - R)(2) = -13, -57, -493, -13977 < 0$ respectively, so $m(2G - R) \ne 1$ in all four cases.
- **Formalized witnesses & repair**:
  - `Papers.arxiv_2301_05431.eq2_16_twoG_sub_R_threshold_ne_one`, `eq2_19_twoG_sub_R_threshold_ne_one`, `eq2_20_twoG_sub_R_threshold_ne_one`, and `eq2_22_twoG_sub_R_threshold_ne_one` (`PolyEquations.lean`) disprove $m(2G - R) = 1$ in each case.
  - `eq2_16_twoG_sub_R_threshold`, `eq2_19_twoG_sub_R_threshold`, `eq2_20_twoG_sub_R_threshold`, and `eq2_22_twoG_sub_R_threshold` compute the exact `polyPosThreshold` values `6`, `6`, `39`, and `40` (yielding `lem22Bound` values `6`, `6`, `39`, `40` in `eq2_16_lem22Bound`–`eq2_22_lem22Bound`). Checking the resulting finite ranges confirms all eight equations in `lemma2_3` remain insoluble.

### 3. Small-Base Gaps in Intermediate Bounds of `lem.2.4` and `theo.1.2`

- **Source locations**: `main.tex:282-284,304-306,387-389,397-399` (, , `arXiv:2301.05431`).
- **Note**:
  - In the proof of Lemma 2.4 for $y = 5$ (`main.tex:304-306`), the paper concludes $z/2 \le 5$ from $2 k^{z/2} \le (2k - 1)^5 + 1 < 32 k^5$. For $2 \le k \le 13$, even the sharper bound allows $z/2 = 6$ (e.g., at $k = 2$, $2 \cdot 2^6 = 128 \le 244 < 1024$), and `< 32 k^5` allows $z/2 = 6$ for $2 \le k \le 15$. (For $y = 3$ at `main.tex:282-284`, `< 8k^3` fails to exclude $z/2 = 4$ for $k \in \{2, 3\}$, though the sharper bound $2k^{z/2} \le (2k - 1)^3 + 1$ still forces $z/2 \le 3$.)
  - In the proof of Theorem 1.2 (`k = \ell^2`), the same inequalities fail to bound $z$ for small bases: `main.tex:387-389` (`y = 3`) does not exclude $z = 7$ when $\ell \in \{2, 3\}$, and `main.tex:397-399` (`y = 5`) does not exclude $z = 11$ when $2 \le \ell \le 13$ (or $2 \le \ell \le 15$ for `< 32\ell^{10}`).
- **Formalized witnesses & repair**:
  - `Papers.arxiv_2301_05431.small_base_bound_gap_witnesses` (`MainTheorems.lean`) records the concrete counterexamples at $k = 2$ and $\ell = 2$.
  - Splitting $2k - 1 = fg$ into $g = 1$ (giving $k \mid y$) and $g \ge 3$ (giving $f < k$ and $2k^{z/2} = f^y + g^y < 2k^y$, resp. $2\ell^z < 2\ell^{2y}$, directly without losing a factor of $2^{y-1}$) repairs the proofs of both `lemma2_4` (`EvenExponent.lean`) and `theorem1_2` (`MainTheorems.lean`) for all $k > 1$.

## Source & Attribution

- **Title**: *An elementary approach to the generalized Ramanujan-Nagell equation*
- **Author(s)**: Elif Kızıldere Mutlu, Maohua Le, Gökhan Soydan
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2301.05431 (`arXiv:2301.05431v1`); arXiv math.NT (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary of Results

For integers $k > 1$, the paper investigates positive integer solutions $(x, y, z)$ to the Terai-type generalized Ramanujan–Nagell equation

$$x^2 + (2k - 1)^y = k^z$$

with $y \in \{3, 5\}$. Every compiled result in `main.tex` is formalized inside `namespace Papers.arxiv_2301_05431` strictly under standard Lean axioms:

- **Modular congruence criterion (`theo.1.1`)**: `Papers.arxiv_2301_05431.theorem1_1` and `theorem1_1_int` show via Jacobi symbols that if $2k - 1$ has a divisor $d \equiv \pm 3 \pmod 8$, no solution exists for $y \in \{3, 5\}$.
- **Asymptotic density 1 (`main.tex:84–88`)**: `Papers.arxiv_2301_05431.tendsto_exceptionalCount_div_one`, `exceptionalCount_ratio_tendsto_euler`, and `density_theorem1_1_eliminated` prove via prime reciprocal divergence in progressions $\pm 3 \pmod 8$ and a CRT sieve that the natural density of parameters $k$ eliminated by Theorem 1.1 is $1$.
- **Square bases (`theo.1.2`)**: `Papers.arxiv_2301_05431.theorem1_2` proves no solution exists with $y \in \{3, 5\}$ whenever $k > 1$ is a square, refining the small-base proof bound so all $k > 1$ are covered.
- **Nonsquare bases & Pell factorization (`theo.1.3`, `lem.2.5`)**: `Papers.arxiv_2301_05431.lemma2_5` and `theorem1_3` establish the $\mathbb{Z}[\sqrt{D}]$ ideal-theoretic factorization with $Z_1 \mid h^+(4D)$ (where $h^+(4D) = \text{\texttt{properClassNumber}}\,D$ is the proper $\mathrm{SL}_2(\mathbb{Z})$ form class number) and reduced regulator bounds (`eq.2.36`, `eq.2.37`).
- **Application to $k = 736$ (Section 4)**: `Papers.arxiv_2301_05431.eq4_1_no_sol`, `eq4_2_no_sol`, and `not_isSol_736` prove unsolvability of $x^2 + 1471^3 = 736^z$ (`eq.4.1`) and $x^2 + 1471^5 = 736^z$ (`eq.4.2`) in positive integers, verifying `wideClassNumber 736 = 4`, `properClassNumber 736 = 8`, and uniqueness of $(X_1, Y_1) = (2577, 95)$ in `eq.4.6`.

Minor statement/proof-bound discrepancies in the preprint (use of wide vs. proper class numbers and quantifier order in Lemma 2.5, four $m(2G - R) = 1$ entries in Lemma 2.3, and small-base proof bounds in Lemma 2.4 / Theorem 1.2) are documented with formal counterexamples and repairs in `## Formalization Notes`.

## Module Map

| Module | Source Coverage | Key Public Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2301_05431/` | Root umbrella | Re-exports all eight submodules |
| `Papers/arxiv_2301_05431/Defs.lean` | `eq.1.2`, `eq.2.32`, §1/§2/§4 class numbers | `IsSol`, `isSol_terai_base`, `properClassNumber`, `wideClassNumber`, `properClassNumber_eq_wideClassNumber_or_two_mul`, `fundOne_isLeast_pell` |
| `Papers/arxiv_2301_05431/PolyBounds.lean` | `lem.2.1`, `eq.2.1`, `lem.2.2` | `lemma2_1`, `polyPosThreshold`, `lem22Bound`, `lemma2_2` |
| `Papers/arxiv_2301_05431/PolyEquations.lean` | `lem.2.3` (`eq.2.15`–`eq.2.22`) | `eq2_15_no_sol`–`eq2_22_no_sol`, `lemma2_3`, `eq2_15_lem22Bound`–`eq2_22_lem22Bound`, `eq2_16_twoG_sub_R_threshold_ne_one`–`eq2_22_twoG_sub_R_threshold_ne_one` |
| `Papers/arxiv_2301_05431/EvenExponent.lean` | `lem.2.4` (`eq.2.23`–`eq.2.31`) | `lemma2_4`, `not_even_z_of_isSol`, `two_not_dvd_z_of_isSol` |
| `Papers/arxiv_2301_05431/Density.lean` | `main.tex:84–88` | `hasDivModThreeOrFive`, `exceptionalCount`, `sum_inv_primesModThreeOrFive_gt`, `tendsto_one_sub_euler_prod`, `tendsto_exceptionalCount_div_one`, `exceptionalCount_ratio_tendsto_euler` |
| `Papers/arxiv_2301_05431/ExponentialPell.lean` | `eq.2.33`–`eq.2.37`, `lem.2.5` | `pell_sol_representation`, `pell_y_dvd_of_sol`, `zsqrtdEquivOrder`, `lemma2_5`, `lemma2_5_int`, `wideClassNumber_three`, `lemma2_5_wide_counterexample`, `lemma2_5_single_class_counterexample` |
| `Papers/arxiv_2301_05431/Application736.lean` | §4 (`eq.4.1`–`eq.4.14`) | `fundOne_46`, `fundOne_736`, `classNumber_K46_eq_one`, `classNumber_K736_eq_one`, `wideClassNumber_736`, `properClassNumber_736`, `eq4_6_reduced_unique`, `eq4_1_no_sol_of_odd`, `eq4_2_no_sol_of_odd` |
| `Papers/arxiv_2301_05431/MainTheorems.lean` | `theo.1.1`–`theo.1.3`, §4 unconditional | `theorem1_1`, `theorem1_1_int`, `density_theorem1_1_eliminated`, `theorem1_2`, `theorem1_3`, `eq4_1_no_sol`, `eq4_2_no_sol`, `not_isSol_736`, `small_base_bound_gap_witnesses` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2301_05431'
```
