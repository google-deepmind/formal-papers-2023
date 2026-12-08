# Difference Independence of the Euler Gamma Function (`arXiv:2303.02767`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Qiongyan Wang and Xiao Yao, *Difference independence of the Euler gamma function*, `arXiv:2303.02767v1` (`main.tex`).

All main results stated in Section 1 (Theorem 1, Corollary 1, Example 1, and Example 2) hold as stated and are proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). During formalization of the Section 2 proof, three minor exposition discrepancies in intermediate steps were identified and resolved; each is recorded below with its compiling Lean witness.

### 1. Monomial-order orientation between eq. (5) and Case 2

- **Location**: `main.tex`, Section 2, lines 216–227 (eq. (5) vs. case 2).
- **Note**: Equation (5) writes the variable ordering as $Y_0 \prec Y_1 \prec \dots \prec Y_{n-1}$, whereas case 2 defines the induced lexicographic order on monomials $Y_0^{i_0} \cdots Y_{n-1}^{i_{n-1}} \prec Y_0^{j_0} \cdots Y_{n-1}^{j_{n-1}}$ by comparing exponents starting from index $0$ ($i_0 < j_0$, or $i_0 = j_0, \dots, i_{k-1} = j_{k-1}$ and $i_k < j_k$). Under the case 2 definition, $Y_1$ has exponent $(0, 1, 0, \dots, 0)$ and $Y_0$ has exponent $(1, 0, 0, \dots, 0)$, so $Y_1 \prec Y_0$ (the reverse of eq. (5)) whenever $n \ge 2$.
- **Lean witness**: `Papers.arxiv_2303_02767.lexLt_single_one_single_zero` in `Papers/arxiv_2303_02767/MonomialOrder.lean` proves `lexLt (Finsupp.single (1 : Fin 2) 1) (Finsupp.single (0 : Fin 2) 1)`.
- **Resolution**: Case 2 itself defines a valid well-founded monomial order (`wellFounded_lexLt`), which is used directly throughout the formalization without affecting Theorem 1 or any subsequent deduction.

### 2. Height minimality vs. strict lexicographic descent

- **Location**: `main.tex`, Section 2, lines 251–258 and 299–301.
- **Note**: The proof defines the height of a nonzero polynomial $P$ as the total $Y$-degree of its lexicographically highest term, selects a nonzero $Q \in \mathcal{S} \setminus \{0\}$ of minimal height, and later concludes that if $H = T - R Q \neq 0$ (after cancelling the highest term so $U = 0$), then the highest term of $H$ is strictly smaller than that of $Q$ in $\prec$, contradicting the choice of $Q$. Under pure lexicographic order $\prec$, however, a strictly smaller leading monomial does not imply smaller or equal height.
- **Lean witness**: `Papers.arxiv_2303_02767.exists_lexLt_and_height_lt` in `Papers/arxiv_2303_02767/MonomialOrder.lean` exhibits $Q = Y_0 + Y_1^2$ and $H = Y_1^2$ in $\mathbb{C}[X, Y_0, Y_1]$, satisfying `lexLt (leadingMonomial H) (leadingMonomial Q)` while `polyHeight Q = 1 < 2 = polyHeight H`.
- **Resolution**: Minimize `leadingMonomial Q` directly under the well-founded lexicographic order `wellFounded_lexLt` (and minimize `(leadingPolyCoeff Q).natDegree` among nonzero elements of $\mathcal{S}$ sharing that leading monomial), formalized as `IsMinimalCounterexample` and `exists_minimalCounterexample` in `Papers/arxiv_2303_02767/ShiftReduction.lean`. Both the cancellation step ($H = 0$) and the final $Y_{k_0} \mid Q$ step then strictly decrease `leadingMonomial` in `lexLt`.

### 3. Nonzero Euclidean remainder of degree zero

- **Location**: `main.tex`, Section 2, lines 284–286 and 296.
- **Note**: When applying Euclidean division in $\mathbb{C}[X]$ to write $\hat{\Psi}_j = R \Psi_j + U$, the paper states that either $U = 0$ or $0 < \deg U < \deg \Psi_j$. In $\mathbb{C}[X]$, a nonzero remainder $U$ can be a nonzero constant of degree $0$, so the strict lower bound $0 < \deg U$ need not hold.
- **Lean witness**: `Papers.arxiv_2303_02767.exists_shift_leadingPolyCoeff_mod_natDegree_zero` in `Papers/arxiv_2303_02767/ShiftReduction.lean` exhibits $n = 1$, $a = (0) \in \mathcal{H}$, and $Q = (X + 1) Y_0$ (nonzero, positive height), for which $\Psi_j(X) = X + 1$, $\hat{\Psi}_j(X) = (X + 2) X = (X + 1)^2 - 1$, and the remainder $U = -1$ is nonzero with $\deg U = 0 < 1 = \deg \Psi_j$.
- **Resolution**: Replacing $0 < \deg U < \deg \Psi_j$ by $U \neq 0 \implies 0 \le \deg U < \deg \Psi_j$ still contradicts Assumption LD (`(leadingPolyCoeff Q).natDegree` minimal), as proved in `gammaShiftOp_eq_mul_of_minimal`.

## Source & Attribution

- **Title**: *Difference independence of the Euler gamma function*
- **Author(s)**: Qiongyan Wang, Xiao Yao
- **Copyright**: Copyright © 2023 Qiongyan Wang, Xiao Yao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.02767 (`arXiv:2303.02767v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization proves all mathematical results established in Qiongyan Wang and Xiao Yao, *Difference independence of the Euler gamma function* (`arXiv:2303.02767v1`, `main.tex`) under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no additional axioms or external hypotheses.

Specifically, let $\mathcal{H} \subseteq \mathbb{C}^n$ (`nonIntDiffSet n`) be the set of tuples $(a_0, \dots, a_{n-1}) \in \mathbb{C}^n$ such that $a_i - a_j \notin \mathbb{Z}$ for all $0 \le i < j \le n - 1$, and let $\Omega(a) \subseteq \mathbb{C}$ (`poleFreeSet a`) be the open connected locus where none of $s + a_i$ is a non-positive integer. The formalization proves:

- **Main Theorem (Theorem 1)**: If $a \in \mathcal{H}$ and $P \in \mathbb{C}[X, Y_0, \dots, Y_{n-1}]$ satisfies $P(s, \Gamma(s + a_0), \dots, \Gamma(s + a_{n-1})) = 0$ on $\Omega(a)$ (or on $U \cap \Omega(a)$ for any nonempty open $U \subseteq \mathbb{C}$, or on all of $\mathbb{C}$), then $P = 0$.
- **Corollary 1**: For $\alpha \in \mathbb{C} \setminus \mathbb{Q}$ (and in particular for any irrational $\alpha \in \mathbb{R}$), the shifted functions $\Gamma(s), \Gamma(s + \alpha), \dots, \Gamma(s + (n - 1)\alpha)$ are algebraically independent over $\mathbb{C}[s]$.
- **Sharpness (Remark 1)**: Restriction to $\mathcal{H}$ is necessary, witnessed by $Z - X Y$ for the unit shift $(0, 1) \notin \mathcal{H}$.
- **Example 1**: Dichotomy for $P \in \mathbb{C}[X, Y, Z]$ vanishing at $(s, \Gamma(s + a_0), \Gamma(s + a_1))$, showing $P = 0$ when $a_1 - a_0 \notin \mathbb{Z}$ and divisibility by $Z - (X + a_0)\cdots(X + a_1 - 1)Y$ when $a_1 - a_0 \in \mathbb{Z}$ with $\Re a_0 < \Re a_1$.
- **Example 2**: Explicit decomposition $Y W - Z^2 - Y Z = Y(W - (X + 1)Z) + Z(X Y - Z)$, membership in $\langle W - (X + 1)Z, Z - X Y \rangle$, and vanishing along $(s, \Gamma(s), \Gamma(s + 1), \Gamma(s + 2))$.

Literature background statements cited in Section 1 (Theorems A–D of Hölder, Bank–Kaufman, Chiang–Feng, and Hardouin) and the unaddressed extensions mentioned in Remarks 1–2 (Nevanlinna small-function coefficients and general ideal characterization) are not proved in the paper and are outside the scope of this formalization. Three minor exposition discrepancies found in the Section 2 proof are documented with compiling witnesses in `## Formalization Notes`.

## Module Map

All declarations live in `namespace Papers.arxiv_2303_02767` under `Papers/arxiv_2303_02767/`:

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2303_02767/AnalyticDomain.lean` | `nonIntDiffSet`, `poleFreeSet`, shift invariance, openness and path-connectedness of `poleFreeSet`, `evalGamma`, holomorphy, and identity principle (`eqOn_zero_poleFreeSet_of_isOpen`). |
| `Papers/arxiv_2303_02767/MonomialOrder.lean` | Pure lexicographic order (`lexLt`, `lexLe`, `wellFounded_lexLt`), variable splitting `splitXEquiv`, `monomialDeg`, `leadingMonomial`, `leadingPolyCoeff`, `polyHeight`, and Section 2 order/height witnesses. |
| `Papers/arxiv_2303_02767/ShiftReduction.lean` | `vanishingIdeal`, difference shift operator `gammaShiftOp`, minimal counterexample selection `IsMinimalCounterexample`, Euclidean reduction `gammaShiftOp_eq_mul_of_minimal`, and Section 2 remainder witness. |
| `Papers/arxiv_2303_02767/DifferenceIndependence.lean` | Root analysis of the shift multiplier `R` (Case 1 outside `{-a_k}`, Case 2 at `-a_{k₀}`) and Theorem 1 (`difference_independence_gamma`, `difference_independence_gamma_of_isOpen`, `difference_independence_gamma_univ`). |
| `Papers/arxiv_2303_02767/Applications.lean` | Corollary 1 (`difference_independence_gamma_arithmetic`, `difference_independence_gamma_irrational`), Example 1 (`example1Divisor`, `example1_not_int_sub`, `example1_int_sub_dvd_of_add_nat`, `example1_int_sub_dvd`), Example 2 (`example2Poly`, `example2_identity`, `example2_mem_ideal`, `example2_vanishing`), `nonIntDiffSet_nonempty`, and `sharpness_unit_shift`. |

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) |
|:--- |:--- |
| Section 1, eq. (4): definition of $\mathcal{H}$ | `nonIntDiffSet`, `mem_nonIntDiffSet_iff`, `nonIntDiffSet_nonempty` |
| Section 1, Theorem 1 | `difference_independence_gamma`, `difference_independence_gamma_of_isOpen`, `difference_independence_gamma_univ` |
| Section 1, Corollary 1 | `difference_independence_gamma_arithmetic`, `difference_independence_gamma_irrational` |
| Section 1, Remark 1 (necessity of $\mathcal{H}$) | `sharpness_unit_shift` |
| Section 1, Example 1 | `example1Divisor`, `evalGamma_example1Divisor`, `example1_not_int_sub`, `example1_int_sub_dvd_of_add_nat`, `example1_int_sub_dvd` |
| Section 1, Example 2 | `example2Poly`, `example2Gen1`, `example2Gen2`, `example2_identity`, `example2_mem_ideal`, `example2_vanishing` |
| Section 2, monomial order & height | `lexLt`, `lexLe`, `wellFounded_lexLt`, `splitXEquiv`, `leadingMonomial`, `leadingPolyCoeff`, `polyHeight` |
| Section 2, vanishing ideal, shift `T`, & eq. (10) | `vanishingIdeal`, `gammaShiftOp`, `IsMinimalCounterexample`, `exists_minimalCounterexample`, `gammaShiftOp_eq_mul_of_minimal` |
