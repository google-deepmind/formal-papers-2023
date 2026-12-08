# On a factorization result of Ştefănescu--II (`arXiv:2308.03046v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the Newton-index polynomial factorization theorems, specializations, remark, and worked examples of Sanjeev Kumar and Jitender Singh, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record three statement discrepancies identified in the compiled LaTeX source of Sanjeev Kumar and Jitender Singh, *"On a factorization result of Ştefănescu--II"* (`arXiv:2308.03046v2`, `Article-II-SKJS-2023v1.tex`). Each item is accompanied by a compiling counterexample on a concrete discrete valuation ring $\mathbb{Z}_{(p)}$ in [`Errata.lean`](Papers/arxiv_2308_03046/Errata.lean) and a amended formulation proved in [`Defs.lean`](Papers/arxiv_2308_03046/Defs.lean), [`MainTheorems.lean`](Papers/arxiv_2308_03046/MainTheorems.lean), or [`Examples.lean`](Papers/arxiv_2308_03046/Examples.lean).

---

### 1. Index Range in the Definition of the Newton Index $e(f)$

- **Source location**: `Article-II-SKJS-2023v1.tex` (`arXiv:2308.03046v2`), Section 1, displayed equation for $e(f)$ (line 62).
- **Note**: The compiled source defines
  $$e(f) = \max_{1 \le i \le n} m_i(f),$$
  where $m_i(f) = (v(a_n) - v(a_i))/(n - i)$ for $0 \le i \le n - 1$. Using $1 \le i \le n$ omits $i = 0$ and includes the undefined index $i = n$. Because $i = 0$ is omitted, the stated product identity $e(fg) = \max(e(f), e(g))$ (line 64) fails for polynomials whose maximum secant slope occurs at $i = 0$, and the inequality $e(f_1) \ge m_0(f_1)$ used in the proof of Theorem 1 (line 169) requires $0$ to lie in the index set.
- **Counterexample**: [`Errata.erratumOne_newtonIndex_one_to_n_ne_max`](Papers/arxiv_2308_03046/Errata.lean#L93-L156) takes the discrete valuation ring $R = \mathbb{Z}_{(3)}$ with the $3$-adic valuation $v_3$ and $f(X) = X^2 + 9X + 3 \in \mathbb{Z}_{(3)}[X]$ ($\deg f = 2$, $f(0) a_2 \neq 0$). Under the literal $1 \le i \le n$ maximum `Errata.newtonIndexOneToN`, $m_1(f) = -2$ whereas $(f \cdot f)(X)$ has degree-$2$ coefficient $3 \cdot 29$ with slope $m_2(f^2) = -1/2$, so $e_{\mathrm{lit}}(f^2) \ge -1/2 > -2 = \max(e_{\mathrm{lit}}(f), e_{\mathrm{lit}}(f))$.
- **Formalized statement**: [`Polynomial.newtonIndex`](Papers/arxiv_2308_03046/Defs.lean#L262-L263) takes the maximum over $0 \le i \le n - 1$ (`Finset.range f.natDegree`), under which [`Polynomial.newtonIndex_mul`](Papers/arxiv_2308_03046/Defs.lean#L468-L615) ($e(fg) = \max(e(f), e(g))$) and all downstream inequalities hold unconditionally.

---

### 2. Degree-0 Factors and Unchecked $m = 3$ Case in the $d = 2$ Remark

- **Source location**: `Article-II-SKJS-2023v1.tex` (`arXiv:2308.03046v2`), Section 1, Remark (line 125).
- **Note**: Under the hypotheses of Theorem 1 with $d = 2$ and $0 < s < n/2$, the Remark concludes: *"So, either $f$ is irreducible, or $f$ has a factor whose degree is equal to one of $(n-s)/2$ and $n-s$."* Two issues affect this statement and its proof:
  1. **Missing primitivity guard / degree-0 disjunct**: Theorem 1 permits reducible non-primitive polynomials over a DVR whose proper non-unit factor has degree $0$ (a non-unit constant). Without either assuming $f$ is primitive or including degree $0$ as a possibility, the Remark fails.
  2. **Incomplete $m = 3$ exclusion in the proof**: The Remark derives $m < 4$ from $n > m(n - s)/2 \ge mn/4$, which only excludes $m \ge 4$ and leaves $m = 1, 2, 3$ open; excluding $m = 3$ requires an additional valuation estimate at the complementary factor degree $n - 3(n-s)/2$.
- **Counterexample**: [`Errata.erratumTwo_remark_d_eq_two_counterexample`](Papers/arxiv_2308_03046/Errata.lean#L198-L300) exhibits $f(X) = 2(4X^3 + 3X + 1) \in \mathbb{Z}_{(2)}[X]$ over $(R, v) = (\mathbb{Z}_{(2)}, v_2)$ with $n = 3$, $s = 1$, and $d = 2$. All hypotheses of Theorem 1 and $0 < s < n/2$ hold ($m_0 = 2/3 < 1 = m_1$, $m_2 = \perp$, $\gcd(v_2(6) - v_2(8), 2) = 2 = u$), yet $f$ is reducible and has no factor of degree $(n-s)/2 = 1$ or $n-s = 2$ because $4X^3 + 3X + 1$ is irreducible over $\mathbb{Q}$.
- **Formalized statement**: [`Polynomial.remark_d_eq_two`](Papers/arxiv_2308_03046/MainTheorems.lean#L807-L862) proves the sharp conclusion allowing degree $0$, $(n-s)/2$, or $n-s$ (explicitly ruling out $m = 3$ by showing the valuation at degree $n_2 = \deg f_2$ would yield $m_{n_2}(f) = m_s(f)$, contradicting strict maximality of $m_s(f)$), and [`Polynomial.remark_d_eq_two_of_isPrimitive`](Papers/arxiv_2308_03046/MainTheorems.lean#L867-L885) recovers the exact $(n-s)/2$ or $n-s$ dichotomy when $f$ is primitive.

---

### 3. Justification of Example 1's Degree-$(n-1)$ Conclusion from Theorem 1 Alone

- **Source location**: `Article-II-SKJS-2023v1.tex` (`arXiv:2308.03046v2`), Section 1, Example 1 (line 139).
- **Note**: In Example 1, for $f = X = a_0 + p^{n-4} a_1 x + p^{n(n-3)-1}(a_2 x^2 + a_n x^n)$ with $n \ge 5$, the authors compute $s = 1$, $u = n - 1$, and $d = \gcd(v_p(a_1) - v_p(a_n), n - 1) = n - 1$, and then write: *"By Theorem 1, the polynomial $X$ is either irreducible, or $X$ has a factor whose degree is a multiple of $n - 1$."* However, with $s = 1$ and $d = n - 1$, Theorem 1 gives $(n - s)/d = (n - 1)/(n - 1) = 1$, so Theorem 1 alone only guarantees a factor whose degree is a multiple of $1$ (see [`Examples.exampleOne_thmOne`](Papers/arxiv_2308_03046/Examples.lean#L266-L280)), not of $n - 1$.
- **Counterexample**: [`Errata.erratumThree_exampleOne_thmOne_counterexample`](Papers/arxiv_2308_03046/Errata.lean#L357-L505) exhibits a primitive polynomial over $(\mathbb{Z}_{(2)}, v_2)$ of degree $n = 5$,
  $$f(X) = (1 + 2X + 8X^2)(1 - 4X + 16X^2 + 64X^3) = 1 - 2X + 16X^2 + 64X^3 + 256X^4 + 512X^5,$$
  satisfying every hypothesis of Theorem 1 with $s = 1$ and $d = n - 1 = 4$ ($m_1(f) = 2$ strictly exceeds $m_0 = 9/5$, $m_2 = 5/3$, $m_3 = 3/2$, $m_4 = 1$, and $u = 5 \cdot 4 \cdot (2 - 9/5) = 4 = d$), yet $f$ factors into irreducible polynomials of degrees $2$ and $3$ over $\mathbb{Q}$ and has no proper non-unit factor whose degree is a multiple of $n - 1 = 4$.
- **Formalized statement**: While Theorem 1 alone does not suffice for Example 1, the stated conclusion of Example 1 itself is nevertheless true for the specific polynomial family $X$: [`Examples.exampleOne_irreducible_or_factor_natDegree_eq`](Papers/arxiv_2308_03046/Examples.lean#L1114-L1151) and [`Examples.exampleOne_int_conclusion`](Papers/arxiv_2308_03046/Examples.lean#L1158-L1211) prove it completely by combining Theorem 1's Newton-index bound with Rouché's theorem (`TauCeti.rouche_add`), complex-conjugate root pairing on $|z| < p^{-(n(n-3)-2)/2}$, and $p$-adic leading-coefficient bounds.

---

### Minor Formalization Notes (Routine Explicit Hypotheses)

- **Theorem 2 domain of $s$**: Line 107 of `Article-II-SKJS-2023v1.tex` states $s \in \{1, 2, \dots, n - 1\}$, whereas condition (b) (lines 112–115) defines the $s = 0$ case and line 183 states *"For $s = 0$, Theorem 2 reduces to Theorem 1."*; [`Polynomial.theoremTwo`](Papers/arxiv_2308_03046/MainTheorems.lean#L495-L518) assumes `s < f.natDegree` (covering $0 \le s < n$) to accommodate both.
- **Theorem 2 lower bound on $\alpha_i$**: In line 119, $\alpha_1, \alpha_2 \in \{1, \dots, (u/d) - 1\}$ implicitly assumes $u/d \ge 2$, which follows from $d$ being a proper divisor of $u \ge 2$ (`f.slopeGcd v s ∣ u` and `f.slopeGcd v s < u`).

## Source & Attribution

- **Title**: *On a factorization result of Ştefănescu--II* (*On a factorization result of \c{S}tef\u{a}nescu--II*)
- **Authors**: Sanjeev Kumar, Jitender Singh
- **Copyright**: Copyright © 2023 Sanjeev Kumar and Jitender Singh (retained by the authors under CC BY 4.0)
- **Source**: [arXiv:2308.03046v2](https://arxiv.org/abs/2308.03046v2) (formalized version: `arXiv:2308.03046v2`, `Article-II-SKJS-2023v1.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The source work and this formalization are provided "as-is" without warranties of any kind; see Section 5 of CC BY 4.0 at [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2308_03046/`, `Papers/arxiv-2308.03046/*.lean`), and `README.md` are an AI-generated adaptation translating the mathematical definitions, theorem statements, proofs, and worked examples of the preprint into Lean 4, together with formal counterexamples and repaired statements documented in `## Formalization Notes`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This formalization covers all formalizable mathematical content in the compiled LaTeX source `Article-II-SKJS-2023v1.tex` (`arXiv:2308.03046v2`, lines 19–229; commented-out LaTeX blocks at lines 76–79, 90, and 207–213 are excluded). Every result is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no `sorry`s and no additional axioms.

Highlights:

- **Canonical DVR and valuation carriers**: General discrete valuation rings `IsDiscreteValuationRing R` equipped with `IsDiscreteValuationRing.dvrIntAddVal R : AddValuation R (WithTop ℤ)`, general valuation domains `(R, v)` with `∀ x, v x = ⊤ → x = 0`, and the concrete localizations `ZLocalDVR.ZLocal p` ($\mathbb{Z}_{(p)}$).
- **Newton index & product law**: Definition of secant slopes `Polynomial.newtonSlopeAt` ($m_i(f)$ for $0 \le i < n$) and Newton index `Polynomial.newtonIndex` ($e(f) = \max_{0 \le i \le n-1} m_i(f)$), proof of $e(fg) = \max(e(f), e(g))$ (`Polynomial.newtonIndex_mul`), and bridges to Newton polygon slopes (`Polynomial.newtonSlopes`).
- **Main factorization theorems**: Formal proofs of Theorem 1 (`Polynomial.theoremOne`), Theorem 2 (`Polynomial.theoremTwo`), Ştefănescu's Theorems A and B (`Polynomial.stefanescuTheoremA`, `Polynomial.stefanescuTheoremB`), the $v(a_n) = 0$ observation (`Polynomial.theoremOne_of_leadingCoeff_val_zero`), and the repaired Remark for $d = 2$, $0 < s < n/2$ (`Polynomial.remark_d_eq_two`, `Polynomial.remark_d_eq_two_of_isPrimitive`).
- **Worked examples over $\mathbb{Z}_{(p)}$ and $\mathbb{Z}$**: Complete verification of Examples 1 and 2 (`Examples.exampleOne_thmOne`, `Examples.exampleOne_irreducible_or_factor_natDegree_eq`, `Examples.exampleOne_int_conclusion`, `Examples.exampleTwo_zLocal`, `Examples.exampleTwo`), including an analytic proof of Example 1's degree-$(n-1)$ dichotomy via Rouché's theorem (`TauCeti.rouche_add`), complex-conjugate root pairing, and $p$-adic valuation bounds.
- **Formal formalization notes disproofs**: Compiling counterexamples on $\mathbb{Z}_{(p)}$ for all three statement discrepancies identified in the source (`Papers/arxiv-2308.03046/Errata.lean`, summarized in `## Formalization Notes`).

## Section-to-Module Mapping

| Source location (`Article-II-SKJS-2023v1.tex`, `arXiv:2308.03046v2`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1, lines 57–64 (secant slopes, Newton index $e(f)$, $e(fg) = \max(e(f), e(g))$) | [`Defs.lean`](Papers/arxiv_2308_03046/Defs.lean) | `IsDiscreteValuationRing.dvrIntAddVal`, `Polynomial.newtonSlopeAt`, `Polynomial.newtonIndex`, `Polynomial.newtonIndex_mul`, `Polynomial.slopeGcd`, `Polynomial.newtonSlopeGap` |
| Section 1 & Section 2, lines 66–125, 153–206 (Theorems A, B, 1, 2, observations, Remark) | [`MainTheorems.lean`](Papers/arxiv_2308_03046/MainTheorems.lean) | `Polynomial.theoremOne`, `Polynomial.theoremTwo`, `Polynomial.stefanescuTheoremA`, `Polynomial.stefanescuTheoremB`, `Polynomial.theoremOne_of_leadingCoeff_val_zero`, `Polynomial.remark_d_eq_two`, `Polynomial.remark_d_eq_two_of_isPrimitive` |
| Localization infrastructure for Examples 1–2 and formalization notes | [`ZLocalDVR.lean`](Papers/arxiv_2308_03046/ZLocalDVR.lean) | `ZLocalDVR.ZLocal`, `ZLocalDVR.instIsDiscreteValuationRingZLocal`, `ZLocalDVR.zLocalToRat`, `ZLocalDVR.exists_mul_eq_of_map_zLocal_eq_mul`, `ZLocalDVR.irreducible_zLocal_iff_irreducible_rat` |
| Section 1, Example 1 (lines 126–140) & Example 2 (lines 141–152) | [`Examples.lean`](Papers/arxiv_2308_03046/Examples.lean) | `Examples.exampleOnePoly`, `Examples.exampleOne_thmOne`, `Examples.exampleOne_irreducible_or_factor_natDegree_eq`, `Examples.exampleOne_int_conclusion`, `Examples.exampleTwoPoly`, `Examples.exampleTwo_zLocal`, `Examples.exampleTwo` |
| Formalization notes counterexamples on $\mathbb{Z}_{(p)}$ | [`Errata.lean`](Papers/arxiv_2308_03046/Errata.lean) | `Errata.newtonIndexOneToN`, `Errata.erratumOne_newtonIndex_one_to_n_ne_max`, `Errata.erratumTwo_remark_d_eq_two_counterexample`, `Errata.erratumThree_exampleOne_thmOne_counterexample` |
| Paper umbrella re-export | [`Papers/arxiv_2308_03046/`](Papers/arxiv_2308_03046/) | Imports `Defs`, `MainTheorems`, `ZLocalDVR`, `Examples`, `Errata` |
