# Second Hankel Determinant of Logarithmic Coefficients for Lune Starlike and Convex Functions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sanju Mandal and Molla Basir Ahamed, *"Second Hankel determinant of
Logarithmic coefficients for Starlike and Convex functions associated with lune"*
(`arXiv:2307.02741v1`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing
Sanju Mandal and Molla Basir Ahamed, *"Second Hankel determinant of Logarithmic coefficients for
Starlike and Convex functions associated with lune"* (`arXiv:2307.02741v1`,
`main.tex`, dated 2023-07-05), together with their formal
counterexamples and amended theorems in `namespace Papers.arxiv_2307_02741`.

---

### 1. Lemma 2.1 (`main.tex` lines 366–375): Complex Conjugation of $\tau_1 \in \mathbb{D}$ in Uniqueness Clauses

#### Source statement
In Section 2 (`main.tex` lines 349–359), Equations (2.2)–(2.4) are stated for $p \in \mathcal{P}$
with $c_1 \ge 0$ and real $\tau_1 \in [0, 1]$:
$$c_1 = 2\tau_1, \quad c_2 = 2\tau_1^2 + 2(1 - \tau_1^2)\tau_2, \quad
c_3 = 2\tau_1^3 + 4(1 - \tau_1^2)\tau_1\tau_2 - 2(1 - \tau_1^2)\tau_1\tau_2^2 +
  2(1 - \tau_1^2)(1 - |\tau_2|^2)\tau_3.$$
In the second and third extremal uniqueness clauses (`main.tex` lines 366–375), the text quantifies
over general complex $\tau_1 \in \mathbb{D}$ while referring back to the unconjugated expressions
in Equations (2.2)–(2.3) (and citing `(2.2)–(2.3)` in place of `(2.2)–(2.4)` on line 371),
even though the rational extremal formulas on lines 368 and 373 display $\overline{\tau_1}$.

#### Mathematical discrepancy and formal counterexample
When $\tau_1 \in \mathbb{D}$ is non-real, the Taylor coefficients of the rational extremal
functions on lines 368 and 373 have $|\tau_1|^2$ in place of $\tau_1^2$ and
$\overline{\tau_1}\tau_2^2$ in place of $\tau_1\tau_2^2$, matching Libera and Złotkiewicz
(*Proc. Amer. Math. Soc.* **85** (1982), 225–230; **87** (1983), 251–257). Moreover, the literal
unconjugated formula can fail to belong to $\mathcal{P}$ altogether: at $\tau_1 = i / 2 \in \mathbb{D}$
and $\tau_2 = 1 \in \mathbb{T}$, $c_1 = i$ and $c_2 = 2(-1/4) + 2(1 + 1/4)(1) = 2$, giving
$|c_2 - c_1^2 / 2| = 5 / 2 > 3 / 2 = 2 - |c_1|^2 / 2$, contrary to the Carathéodory–Toeplitz
inequality on $\mathcal{P}$.

* **Counterexample theorem**: `Papers.arxiv_2307_02741.not_exists_caratheodory_unconjugated_tau2`
  (`Papers/arxiv_2307_02741/PreliminaryLemmas.lean`).
* **Amended theorems**:
  `Papers.arxiv_2307_02741.caratheodory_unique_of_norm_tau2_eq_one`
  (`PreliminaryLemmas.lean`) and
  `Papers.arxiv_2307_02741.caratheodory_unique_of_norm_tau3_eq_one`
  (`CaratheodoryExtremals.lean`) prove uniqueness for arbitrary complex $\tau_1 \in \mathbb{D}$
  with $1 - |\tau_1|^2$ and $\overline{\tau_1}\tau_2^2$, while
  `caratheodory_unique_of_real_tau1_of_norm_tau2_eq_one` and
  `caratheodory_unique_of_real_tau1_of_norm_tau3_eq_one` specialize directly to literal Equations
  (2.2)–(2.4) for real $\tau_1 \in [0, 1)$.

---

### 2. Theorem 4.1 & Equation (4.8) (`main.tex` lines 493–498 and 559–568): Sharpness Witness for $\mathcal{C}_{\text{\leftmoon}}$

#### Source statement
Theorem 4.1 (`main.tex` lines 488–498) states that every
$f \in \mathcal{C}_{\text{\leftmoon}}$ satisfies $|H_{2,1}(F_f / 2)| \le 23 / 3264$ (Equation (4.1)),
and asserts (`main.tex` lines 493–497 and 559–568) that equality is attained by
$h \in \mathcal{C}_{\text{\leftmoon}}$ defined via
$$h_0(z) = z \exp\left(\sqrt{\frac{69}{68}} \int_0^z \frac{x^2 + \sqrt{1 + x^4} - 1}{x}\, dx\right),
\qquad h(z) = \int_0^z \frac{h_0(x)}{x}\, dx,$$
noting $a_2 = a_4 = 0$, $a_3 = \frac{\sqrt{69}}{12\sqrt{17}}$, and printing
$|H_{2,1}(F_h / 2)| = 23 / 32640$ on line 567 (a typographical extra zero for $23 / 3264$).

#### Mathematical discrepancy and formal counterexample
While the upper bound $|H_{2,1}(F_f / 2)| \le 23 / 3264$ and its sharpness over
$\mathcal{C}_{\text{\leftmoon}}$ both hold, the specific candidate $h$ in Equation (4.8) does not
belong to $\mathcal{C}_{\text{\leftmoon}}$:

1. Differentiating $h'(z) = h_0(z) / z = \exp\left(\sqrt{\frac{69}{68}} G(z)\right)$ yields
   $$1 + \frac{z h''(z)}{h'(z)} = 1 + \sqrt{\frac{69}{68}}\left(q(z^2) - 1\right)$$
   (`one_add_mul_deriv_div_paperConvexCandidate`), which dilates $q(z^2) - 1$ by
   $\sqrt{69 / 68} > 1$ so that the image of $\mathbb{D}$ exits the lune $q(\mathbb{D})$ near
   $z = \pm 1$.
2. Equivalently, $a_2(h) = 0$ (`taylorCoeffZero_paperConvexCandidate`), whereas every
   $f \in \mathcal{C}_{\text{\leftmoon}}$ with $a_2(f) = 0$ has $c_1 = 4 a_2(f) = 0$ (Case 2 of
   the proof) and therefore satisfies $|H_{2,1}(F_f / 2)| = |c_2|^2 / 576 \le 1 / 144$
   (`norm_logHankelDet_le_of_isConvexLune_of_coeff_two_eq_zero`). Because
   $|H_{2,1}(F_h / 2)| = 23 / 3264 = 69 / 9792 > 68 / 9792 = 1 / 144$
   (`norm_logHankelDet_paperConvexCandidate`), $h$ cannot belong to $\mathcal{C}_{\text{\leftmoon}}$.

In Case 3 of the paper's proof (`main.tex` line 551), the quadratic
$(16 + 4\tau_1^2 - 17\tau_1^4) / 2304$ attains $23 / 3264$ at $\tau_1 = \sqrt{2 / 17} \in (0, 1)$
and $\tau_2 = -1 \in \mathbb{T}$, which corresponds to a Carathéodory function with nonzero first
coefficient $c_1 = 2\sqrt{2 / 17}$ ($a_2 = \frac{1}{2}\sqrt{2 / 17} \ne 0$).

* **Counterexample theorem**:
  `Papers.arxiv_2307_02741.not_isConvexLune_paperConvexCandidate`
  (`Papers/arxiv_2307_02741/ConvexLuneHankel.lean`), accompanied by
  `isNormalizedAnalytic_paperConvexCandidate`, `taylorCoeffZero_paperConvexCandidateAux`,
  `taylorCoeffZero_paperConvexCandidate`, `norm_logHankelDet_paperConvexCandidate`, and
  `one_add_mul_deriv_div_paperConvexCandidate`.
* **Amended sharpness witness and main theorem**:
  `Papers.arxiv_2307_02741.convexLuneExtremal` (`ConvexLuneHankel.lean`), constructed from
  `caratheodoryExtremalTwo (√(2 / 17)) (-1)` via Ma–Minda ODE realization
  (`Complex.exists_isMaMindaConvex_eq_comp_cayleySchwarzMap`), belongs to
  $\mathcal{C}_{\text{\leftmoon}}$ (`isConvexLune_convexLuneExtremal`) and satisfies
  $|H_{2,1}(F_f / 2)| = 23 / 3264$ (`norm_logHankelDet_convexLuneExtremal`), establishing
  `isGreatest_norm_logHankelDet_convexLune`.

## Source & Attribution

- **Title**: *Second Hankel determinant of Logarithmic coefficients for Starlike and Convex functions associated with lune*
- **Author(s)**: Sanju Mandal, Molla Basir Ahamed
- **Copyright**: Copyright © 2023 Sanju Mandal, Molla Basir Ahamed (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02741 (`arXiv:2307.02741v1`, `arXiv:2307.02741`); arXiv math.CV (2023-07-05)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate identities, preliminary lemmas, and sharp Hankel-determinant bounds in
`arXiv:2307.02741v1` are formalized in `namespace Papers.arxiv_2307_02741` and proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero additional axioms or
unproved hypotheses:

- **Starlike lune class $\mathcal{S}^*_{\text{\leftmoon}}$ (Section 3, Theorem 3.1)**:
  $|H_{2,1}(F_f / 2)| \le 1 / 16$ for all $f \in \mathcal{S}^*_{\text{\leftmoon}}$
  (`norm_logHankelDet_le_of_isStarlikeLune`), with equality attained by the closed-form extremal
  function $g(z) = z \exp\left(\int_0^z \frac{x^2 + \sqrt{1 + x^4} - 1}{x}\, dx\right)$
  (`starlikeLuneExtremal`, `isGreatest_norm_logHankelDet_starlikeLune`).
- **Convex lune class $\mathcal{C}_{\text{\leftmoon}}$ (Section 4, Theorem 4.1)**:
  $|H_{2,1}(F_f / 2)| \le 23 / 3264$ for all $f \in \mathcal{C}_{\text{\leftmoon}}$
  (`norm_logHankelDet_le_of_isConvexLune`), with sharpness established via `convexLuneExtremal`
  (`isGreatest_norm_logHankelDet_convexLune`).
- **Source statement notes (`## Formalization Notes`)**: Two statement discrepancies in `arXiv:2307.02741v1` —
  complex conjugation of $\tau_1 \in \mathbb{D}$ in the extremal uniqueness clauses of Lemma 2.1,
  and non-membership in $\mathcal{C}_{\text{\leftmoon}}$ of the candidate $h$ in Equation (4.8) —
  are documented in `## Formalization Notes` alongside formal counterexamples
  (`not_exists_caratheodory_unconjugated_tau2`, `not_isConvexLune_paperConvexCandidate`) and
  amended statements.

## Module Map

- `Papers/arxiv_2307_02741/`: top-level umbrella module re-exporting all submodules.
- `Papers/arxiv_2307_02741/LuneClasses.lean`: lune kernel $q(z) = z + \sqrt{1 + z^2}$
  (`luneKernel`), conformal image `{w ∈ ℂ : |w^2 - 1| < 2|w|}` (`mem_image_luneKernel_ball_iff`),
  subordination characterizations (Definition 1.1), $\mathcal{S}^*_{\text{\leftmoon}}$
  (`IsStarlikeLune`, including modulus-inequality equivalence
  `isStarlikeLune_iff_isSchlicht_and_norm_le`), $\mathcal{C}_{\text{\leftmoon}}$ (`IsConvexLune`),
  Alexander duality (`isConvexLune_iff_isStarlikeLune_mul_deriv`), and rotational invariance.
- `Papers/arxiv_2307_02741/LogarithmicIdentities.lean`: logarithmic coefficients
  $\gamma_1, \dots, \gamma_5$ (Eq. (1.3)), $\gamma_n(\mathrm{koebeFun}) = 1 / n$ for $n \ge 1$
  (`logCoeff_koebeFun`), and $H_{2,1}(F_f / 2) = \frac{1}{48}(a_2^4 - 12 a_3^2 + 12 a_2 a_4)$
  (Eq. (1.4)) with rotational equivariance.
- `Papers/arxiv_2307_02741/PreliminaryLemmas.lean`: Carathéodory coefficient bound $|c_n| \le 2$
  (Eq. (2.1)), Libera–Złotkiewicz parameterization (Lemma 2.1, Eqs. (2.2)–(2.4)), first and second
  extremal uniqueness theorems, non-real $\tau_1$ counterexample
  (`not_exists_caratheodory_unconjugated_tau2`), and all branches of Choi–Kim–Sugawa Lemma 2.2.
- `Papers/arxiv_2307_02741/CaratheodoryExtremals.lean`: third-order rational extremal Carathéodory
  function `caratheodoryExtremalThree`, membership in $\mathcal{P}$, Taylor coefficients
  $c_1, c_2, c_3$, and uniqueness when $|\tau_1| < 1$, $|\tau_2| < 1$, $|\tau_3| = 1$
  (Lemma 2.1).
- `Papers/arxiv_2307_02741/LuneIntegral.lean`: closed-form holomorphic primitive `luneSqIntegral`
  of $(x^2 + \sqrt{1 + x^4} - 1) / x$ on the unit disc and origin derivatives up to order `4` of
  $\exp(c \cdot G(z))$.
- `Papers/arxiv_2307_02741/StarlikeLuneHankel.lean`: Section 3 Carathéodory–Taylor identities
  (Eqs. (3.2)–(3.6)), Cases 1–3 (Eq. (3.7)), sharp bound
  $|H_{2,1}(F_f / 2)| \le 1 / 16$ (Theorem 3.1, Eq. (3.1)), and closed-form extremal
  `starlikeLuneExtremal`.
- `Papers/arxiv_2307_02741/ConvexLuneHankel.lean`: Section 4 Carathéodory–Taylor identities
  (Eqs. (4.2)–(4.6)), Cases 1–3 (Eq. (4.7)), sharp bound
  $|H_{2,1}(F_f / 2)| \le 23 / 3264$ (Theorem 4.1, Eq. (4.1)), genuine extremal
  `convexLuneExtremal`, and formal analysis of Equation (4.8) (`paperConvexCandidate`,
  `not_isConvexLune_paperConvexCandidate`).

## Source Correspondence

| Source item (`main.tex`) | Lean declaration(s) |
|:--- |:--- |
| Definition 1.1 | `isSubordinate_iff_exists_schwarz`, `isSubordinate_iff_image_subset_of_injOn` |
| Lune kernel $q(z)$ & classes $\mathcal{S}^*_{\text{\leftmoon}}$, $\mathcal{C}_{\text{\leftmoon}}$ (Section 1, Eqs. (1.1)–(1.2)) | `luneKernel`, `injOn_luneKernel_ball`, `mem_image_luneKernel_ball_iff`, `IsStarlikeLune`, `isStarlikeLune_iff_isSchlicht_and_norm_le`, `IsConvexLune`, `isConvexLune_iff_isStarlikeLune_mul_deriv` |
| Logarithmic coefficients $\gamma_1, \dots, \gamma_5$ & Koebe $\gamma_n = 1/n$ (Eq. (1.3)) | `IsNormalizedAnalytic.logCoeff_one_formula`–`IsNormalizedAnalytic.logCoeff_five`, `logCoeff_koebeFun` |
| $H_{2,1}(F_f / 2)$ formula & rotational invariance (Eq. (1.4)) | `logHankelDet_two_one_formula`, `logHankelDet_rotateNormalized_eq`, `norm_logHankelDet_rotateNormalized` |
| Carathéodory bound & Lemma 2.1 (Eq. (2.1), Lemma 2.1, Eqs. (2.2)–(2.4)) | `norm_caratheodoryCoeff_le_two`, `liberaZlotkiewicz_nonneg_repr`, `caratheodory_unique_of_norm_tau1_eq_one`, `caratheodory_unique_of_norm_tau2_eq_one`, `caratheodory_unique_of_norm_tau3_eq_one`, `not_exists_caratheodory_unconjugated_tau2` |
| Lemma 2.2 | `choiKimSugawa_max_closedBall`, `choiKimSugawa_case_one_ge`, `choiKimSugawa_case_one_lt`, `choiKimSugawa_case_two_first`, `choiKimSugawa_case_two_second`, `choiKimSugawa_case_two_otherwise`, `choiKimSugawaR_first`, `choiKimSugawaR_second`, `choiKimSugawaR_otherwise` |
| Theorem 3.1 (Eqs. (3.1)–(3.7)) | `IsStarlikeLune.exists_caratheodory_coeff_two_three_four`, `logHankelDet_starlikeLune_caratheodory`, `logHankelDet_starlikeLune_tau`, `norm_starlikeLune_tau_le`, `norm_logHankelDet_le_of_isStarlikeLune`, `starlikeLuneExtremal`, `isGreatest_norm_logHankelDet_starlikeLune` |
| Theorem 4.1 (Eqs. (4.1)–(4.8)) | `IsConvexLune.exists_caratheodory_coeff_two_three_four`, `logHankelDet_convexLune_caratheodory`, `logHankelDet_convexLune_tau`, `norm_convexLune_tau_le`, `norm_logHankelDet_le_of_isConvexLune`, `convexLuneExtremal`, `isGreatest_norm_logHankelDet_convexLune`, `paperConvexCandidate`, `not_isConvexLune_paperConvexCandidate` |
