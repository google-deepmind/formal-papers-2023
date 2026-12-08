# Formalization of `arXiv:2305.07115v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of:

> Rabia Hameed and Sidra Nosheen, *Relationship Between the $2n$-points Binary and $(3n-1)$-points Quaternary Approximating Subdivision Schemes*, `arXiv:2305.07115v1` (2023).

All sound definitions, lemmas, theorems, corollaries, and Table 1 invariants in `arXiv:2305.07115v1` (`Sidra-Paper-April-2023.tex`) are proved, while specific mathematical discrepancies in Corollary 3.6 (convex vs. affine wording), Definition 4.1 (transition-matrix indexing), and all 12 numerical Hölder regularities in Theorems 4.1–4.6 are formally disproved and repaired with exact values or certified sharp intervals (see [`## Formalization Notes`](#formalization-notes)). Every declaration lives inside `namespace Papers.arxiv_2305_07115` and is verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external axioms.

## Source & Attribution

- **Title**: *Relationship between the 2n-points binary and (3n-1)-points quaternary approximating subdivision schemes*
- **Author(s)**: Rabia Hameed, Sidra Nosheen
- **Copyright**: Copyright © 2023 Rabia Hameed, Sidra Nosheen (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.07115 (`arXiv:2305.07115v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Fidelity

- **Sections 1–2 (`SubdivisionBasics`, `SubdivisionEven`, `SubdivisionOdd`, `SubdivisionLaurent`)**: Formalizes the general univariate `r`-ary subdivision operator, the dual `2n`-point binary approximating subdivision scheme, Lemma 2.1 (two-step four-rule expansion), and Theorems 2.2–2.5 for both even `n = 2m` and odd `n = 2m + 1`, establishing exact equivalence between one step of the induced `(3n - 1)`-point relaxed quaternary scheme and two steps of the parent `2n`-point binary scheme, together with the Laurent-symbol squaring identity $U_{3n-1}(c) = c^{-1}\mu_{2n}(c)\mu_{2n}(c^2)$ and smoothing-factor transfer.
- **Section 3 (`ApplicationsEven`, `ApplicationsOdd`)**: Formalizes Corollaries 3.1–3.7 covering all seven concrete binary/quaternary pairs (4/5, 8/11, 12/17, 2/3 Chaikin, 6/8, 10-point signed/14, and 10-point positive/14), verifying exact mask weights, one-step equivalence with two binary steps, affine invariance, and exact Laurent-polynomial factorizations. Figures 1–7 in Section 3 are illustrative numerical curve plots of these schemes and are outside the scope of theorem proving.
- **Section 4 (`HolderBasics`, `HolderJSR`, `HolderSquaring`, `HolderTools`, `HolderEven`, `HolderOdd`)**: Formalizes Definition 4.1 for both the standard Dyn–Levin transition family ($q = 0, \dots, s - 1$) and the paper's extended transition family ($q = 0, \dots, t$), proves the general binary-to-quaternary joint spectral radius squaring and Hölder regularity invariance theorem, computes the exact Hölder regularity $5 - \log_2(11/6)$ for the 4/5-point pair, establishes certified sharp regularity intervals for all six pairs in Theorems 4.1–4.6, and formally disproves all 12 numerical values stated in Theorems 4.1–4.6.
- **Section 5 (`PolynomialPrecisionTheory`, `PolynomialPrecision`)**: Formalizes Degree of Precision (DoP) and Degree of Polynomial Generation (DoG) via dual-grid and generation-moment characterizations, proves preservation of both invariants under binary-to-quaternary conversion, and certifies all seven binary/quaternary rows of Table 1.

## Module Map

| Module | Paper Coverage |
| --- | --- |
| `Papers/arxiv_2305_07115/` | Public umbrella exporting all modules |
| `Papers/arxiv_2305_07115/SubdivisionBasics.lean` | Section 1; Section 2, Lemma 2.1 |
| `Papers/arxiv_2305_07115/SubdivisionEven.lean` | Section 2, Theorems 2.2 & 2.3 (`n = 2m`) |
| `Papers/arxiv_2305_07115/SubdivisionOdd.lean` | Section 2, Theorems 2.4 & 2.5 (`n = 2m + 1`) |
| `Papers/arxiv_2305_07115/SubdivisionLaurent.lean` | Laurent symbol calculus & squaring transfer |
| `Papers/arxiv_2305_07115/ApplicationsEven.lean` | Section 3, Corollaries 3.1, 3.2, 3.3 (4/5, 8/11, 12/17) |
| `Papers/arxiv_2305_07115/ApplicationsOdd.lean` | Section 3, Corollaries 3.4, 3.5, 3.6, 3.7 (2/3, 6/8, 10/14) |
| `Papers/arxiv_2305_07115/HolderBasics.lean` | Section 4, Definition 4.1 & sandwich inequalities |
| `Papers/arxiv_2305_07115/HolderJSR.lean` | Structural joint spectral radius lemmas |
| `Papers/arxiv_2305_07115/HolderSquaring.lean` | Binary-to-quaternary symbol squaring & JSR reduction |
| `Papers/arxiv_2305_07115/HolderTools.lean` | Collatz–Wielandt, LU-determinant & norm bounding tools |
| `Papers/arxiv_2305_07115/HolderEven.lean` | Section 4, Theorems 4.1, 4.3, 4.6 (bounds & disproofs) |
| `Papers/arxiv_2305_07115/HolderOdd.lean` | Section 4, Theorems 4.2, 4.4, 4.5 (bounds & disproofs) |
| `Papers/arxiv_2305_07115/PolynomialPrecisionTheory.lean` | Section 5 general DoP / DoG moment theory |
| `Papers/arxiv_2305_07115/PolynomialPrecision.lean` | Section 5, Table 1 certification for all seven pairs |

## Formalization Notes

The following mathematical discrepancies in the compiled source of Rabia Hameed and Sidra Nosheen, *Relationship Between the $2n$-points Binary and $(3n-1)$-points Quaternary Approximating Subdivision Schemes*, `arXiv:2305.07115v1` (`Sidra-Paper-April-2023.tex`), were identified and resolved with formal counterexamples and repairs:

1. **Section 3, Corollary 3.6 (`Sidra-Paper-April-2023.tex:856, 863`) — affine vs. convex combination**:
   - **Compiled statement**: Corollary 3.6 states that the 10-point binary subdivision rule and mask and its induced 14/15-point relaxed quaternary rule and mask form "convex combinations" of control points.
   - **Mathematical divergence**: Both masks contain strictly negative weights, including $\beta_{-6} = -138567/33554432 < 0$ and $\tilde{b}_1 = -879424975/562949953421312 < 0$, so the rules are affine combinations (weights sum to $1$) rather than convex combinations.
   - **Formalization**: Certified in `Papers/arxiv_2305_07115/ApplicationsOdd.lean` by `Papers.arxiv_2305_07115.cor6_convex_combination_disproved`, `Papers.arxiv_2305_07115.cor6_binary_not_convex`, `Papers.arxiv_2305_07115.cor6_quaternary_not_convex`, `Papers.arxiv_2305_07115.beta10Signed_sum_one`, and `Papers.arxiv_2305_07115.cor6_mask_sum_one`. Downstream results not formalized (depend on refuted Corollary 3.6 convex-combination claim): None.

2. **Section 4, Definition 4.1 (`Sidra-Paper-April-2023.tex:973-999`) — transition-matrix index range**:
   - **Compiled statement**: Definition 4.1 defines the $t \times t$ transition matrices $(E_q)_{ij} = e_{t + i - s j + q}$ for $q = 0, 1, \dots, t$ (a family of $t + 1$ matrices) rather than the standard Dyn–Levin index set $q = 0, 1, \dots, s - 1$, and prints $i_l \in [0, 1]$ inside the joint spectral radius display.
   - **Mathematical divergence**: Including shifts $q \ge s$ can strictly increase the joint spectral radius and break binary-to-quaternary regularity invariance. Specifically, for the 10-point signed / 14-point pair of Corollary 3.6, the extended binary family $\{E_0, \dots, E_8\}$ contains $E_4$ with $\rho(E_4) \ge 432/5 = 86.4$, giving extended binary regularity strictly below $32/7 \approx 4.57143$, whereas the extended quaternary family has regularity strictly above $55/12 \approx 4.58333$. Under the standard Dyn–Levin family ($q < s$), binary and quaternary regularities coincide for every pair whose binary joint spectral radius satisfies $|e_0| \le \rho_2$.
   - **Formalization**: Both transition families (`dynLevinFamily` / `holderRegularity` and `paperTransitionFamily` / `paperHolderRegularity`) are formalized in `Papers/arxiv_2305_07115/HolderBasics.lean`; general binary–quaternary invariance for `holderRegularity` is proved in `Papers/arxiv_2305_07115/HolderSquaring.lean` (`Papers.arxiv_2305_07115.holderRegularity_quaternary_eq_binary`), and the strict separation on the 10-point signed / 14-point pair under the extended family is proved in `Papers/arxiv_2305_07115/HolderOdd.lean` (`Papers.arxiv_2305_07115.def4_1_paperTransition_invariance_disproved` and `Papers.arxiv_2305_07115.paperHolderRegularity_binary10Signed_lt_quaternary14Signed`). Downstream results not formalized: None.

3. **Section 4, Theorems 4.1–4.6 (`Sidra-Paper-April-2023.tex:1005-1228, 1231-1233, 1362-1364, 1635-1640, 1776-1778`) — numerical Hölder regularity values**:
   - **Compiled statements**: Theorems 4.1–4.6 report 12 specific decimal values for the Hölder regularities of the six binary/quaternary pairs:
     - Theorem 4.1 (4-point / 5-point): `4.124809715` and `4.12397897` (`4.123978973` in the proof at line 1226).
     - Theorem 4.2 (6-point / 8-point): `6.383689358` and `6.378805452`.
     - Theorem 4.3 (8-point / 11-point): `8.575077912` and `8.561638397`.
     - Theorem 4.4 (10-point signed / 14-point): `3.768111637` and `4.571743466`.
     - Theorem 4.5 (10-point positive / 14-point): `10.67905327` and `10.65483615`.
     - Theorem 4.6 (12-point / 17-point): `12.72368201` and `12.69332847`.
   - **Mathematical divergence**: Every one of the 12 claimed numerical values is strictly smaller than the true Hölder regularity under both the standard Dyn–Levin definition (`holderRegularity`) and the paper's extended `q = 0, ..., t` family (`paperHolderRegularity`). In the proof of Theorem 4.1 (`Sidra-Paper-April-2023.tex:1055-1227`), the proof substitutes larger numbers (such as `1.8352` in place of the exact $L^\infty$ row-sum norm `11/6 = 1.8333...` for `E_0, E_1, E_2`) and sets the joint spectral radius $\xi$ equal to the arithmetic midpoint of its spectral-radius lower bound and norm upper bound.
   - **Sharp repairs and formal disproofs**:
     - **Theorem 4.1 (4-point / 5-point)**: Exact value $5 - \log_2(11/6) = 5 - \log_4(121/36) \in (4.1255, 4.1256)$ for both binary and quaternary schemes and both transition families (`Papers.arxiv_2305_07115.holderRegularity_binary4_eq`, `Papers.arxiv_2305_07115.paperHolderRegularity_binary4_eq`, `Papers.arxiv_2305_07115.holderRegularity_quaternary5_eq`, `Papers.arxiv_2305_07115.paperHolderRegularity_quaternary5_eq`, `Papers.arxiv_2305_07115.holderRegularity_binary4_bounds`, `Papers.arxiv_2305_07115.thm4_1_paper_claims_disproved` in `Papers/arxiv_2305_07115/HolderEven.lean`).
     - **Theorem 4.2 (6-point / 8-point)**: Binary and quaternary Dyn–Levin regularities are equal and all four variants lie strictly in $(32/5, 77/12) = (6.4, 6.4166\dots)$ (`Papers.arxiv_2305_07115.holderRegularity_quaternary8_eq_binary6`, `Papers.arxiv_2305_07115.thm4_2_paper_claims_disproved` in `Papers/arxiv_2305_07115/HolderOdd.lean`).
     - **Theorem 4.3 (8-point / 11-point)**: Binary and quaternary Dyn–Levin regularities are equal and all four variants lie strictly in $(8.649, 8.67)$ (`Papers.arxiv_2305_07115.holderRegularity_quaternary11_eq_binary8`, `Papers.arxiv_2305_07115.thm4_3_paper_claims_disproved` in `Papers/arxiv_2305_07115/HolderEven.lean`).
     - **Theorem 4.4 (10-point signed / 14-point)**: Binary and quaternary Dyn–Levin regularities are equal and lie strictly in $(55/12, 49/10) = (4.5833\dots, 4.9)$; under the extended family, the quaternary regularity lies in $(55/12, 49/10)$ while the binary regularity lies in $(21/5, 32/7) = (4.2, 4.5714\dots)$ (`Papers.arxiv_2305_07115.holderRegularity_quaternary14Signed_eq_binary10Signed`, `Papers.arxiv_2305_07115.thm4_4_paper_claims_disproved` in `Papers/arxiv_2305_07115/HolderOdd.lean`).
     - **Theorem 4.5 (10-point positive / 14-point)**: Binary and quaternary Dyn–Levin regularities are equal and all four variants lie strictly in $(54/5, 76/7) = (10.8, 10.8571\dots)$ (`Papers.arxiv_2305_07115.holderRegularity_quaternary14Pos_eq_binary10Pos`, `Papers.arxiv_2305_07115.thm4_5_paper_claims_disproved` in `Papers/arxiv_2305_07115/HolderOdd.lean`).
     - **Theorem 4.6 (12-point / 17-point)**: Binary and quaternary Dyn–Levin regularities are equal and all four variants lie strictly in $(12.905, 12.941)$ (`Papers.arxiv_2305_07115.holderRegularity_quaternary17_eq_binary12`, `Papers.arxiv_2305_07115.thm4_6_paper_claims_disproved` in `Papers/arxiv_2305_07115/HolderEven.lean`).
   - Downstream results not formalized: None.
