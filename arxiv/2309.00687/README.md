# On Linear Codes with Random Multiplier Vectors and the Maximum Trace Dimension Property

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Márton Erdélyi, Pál Hegedűs, Sándor Z. Kiss, and Gábor P. Nagy
- **Source**: `arXiv:2309.00687v1` (2023)
- **Umbrella Module**: `Papers.arxiv_2309_00687` (`Papers/arxiv_2309_00687/`)

## Source & Attribution

- **Title**: *On Linear Codes with Random Multiplier Vectors and the Maximum Trace Dimension Property*
- **Author(s)**: Márton Erdélyi, Pál Hegedűs, Sándor Z. Kiss, Gábor P. Nagy
- **Copyright**: Copyright © 2023 Márton Erdélyi, Pál Hegedűs, Sándor Z. Kiss, Gábor P. Nagy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00687 (`arXiv:2309.00687v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This directory contains a Lean 4 formalization of `arXiv:2309.00687v1` proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`). All declarations reside in
`namespace Papers.arxiv_2309_00687`.

Let $C \le \mathbb{F}_{q^m}^n$ be a linear code of length $n$, dimension $k$, minimum Hamming
distance $d$, and Singleton defect $h = n + 1 - k - d$ over a degree-$m$ extension
$\mathbb{F}_{q^m} / \mathbb{F}_q$ of finite fields. For a multiplier vector
$\boldsymbol{a} = (a_1, \dots, a_n) \in (\mathbb{F}_{q^m}^*)^n$, let
$C_{\boldsymbol{a}} = \{(a_1 x_1, \dots, a_n x_n) \mid \boldsymbol{x} \in C\}$ and let
$\mathrm{Tr}(C_{\boldsymbol{a}}) \le \mathbb{F}_q^n$ denote its coordinatewise trace code. The code
$C_{\boldsymbol{a}}$ has *maximum trace dimension* if
$\dim_{\mathbb{F}_q}(\mathrm{Tr}(C_{\boldsymbol{a}})) = m k$, and $P_C$ denotes the proportion of
multiplier vectors $\boldsymbol{a} \in (\mathbb{F}_{q^m}^*)^n$ for which $C_{\boldsymbol{a}}$ has
maximum trace dimension.

The formalization covers:

1. **Trace codes, subfield subcodes, Delsarte duality, and generalized Hamming weight bounds
   (Sections 2–3)**:
   - Coordinatewise trace codes, subfield subcodes, multiplier-rescaled codes, generalized
     Reed–Solomon codes, and alternant codes $\mathcal{A}_k(\boldsymbol{x}, \boldsymbol{a})$.
   - Delsarte's theorem $\mathrm{Tr}(C)^\perp = (C^\perp)|_{\mathbb{F}_q}$ and
     $(C^\perp)_{\boldsymbol{a}^{-1}} \cap \mathbb{F}_q^n = \mathrm{Tr}(C_{\boldsymbol{a}})^\perp$,
     together with the dimension lower bounds $\dim(C|_{\mathbb{F}_q}) \ge n - m(n - k)$ and
     $\dim(\mathcal{A}_k(\boldsymbol{x}, \boldsymbol{a})) \ge n - m k$.
   - Equivalence of the four characterizations of maximum trace dimension (subcode inheritance,
     nonvanishing trace on nonzero codewords, and trivial intersection with the trace kernel) and
     the necessary generalized Hamming weight condition $d_i(C) \ge i m$ for all $1 \le i \le k$.
2. **Random matrix rank probabilities, repetition codes, direct sums, and sharpness
   (Section 3)**:
   - Full-rank probability $S_1(n, q) = \prod_{i=1}^n (1 - q^{-i})$ for uniformly random
     $n \times n$ matrices over $\mathbb{F}_q$, convergence to the infinite $q$-Pochhammer product
     $S(q) = \prod_{i=1}^\infty (1 - q^{-i})$, and linear-independence probability
     $S_2(n, q) = \prod_{j=0}^{n-1} \frac{q^n - q^j}{q^n - 1} = S_1(n, q) (1 + \frac{1}{q^n - 1})^n$
     for $n$ uniformly random nonzero vectors in $\mathbb{F}_q^n \setminus \{0\}$.
   - Exact formula $P_C = S_2(m, q)$ for the $m$-fold repetition code over $\mathbb{F}_{q^m}$,
     multiplicativity $P_{C_1 \oplus C_2} = P_{C_1} P_{C_2}$ under direct sums of linear codes,
     $P_C = S_2(m, q)^k > 0$ and $d_i(C) = i m$ for the $k$-fold direct sum of the $m$-fold
     repetition code, and the explicit family $C'(q, m, k)$ of length $n = m k$, dimension $k$,
     minimum distance $d = (m - 1)(k - 1)$, and Singleton defect $h = m$ with $P_{C'} = 0$ whenever
     $m > 2$ and $2 \le k \le q^m / m$.
3. **Singleton-defect lower bound on $P_C$ and random alternant codes (Sections 1, 4, and 5)**:
   - Double-counting identity
     $\lambda(C) = |(\mathbb{F}_{q^m}^*)^n|^{-1} \sum_{\boldsymbol{a}} q^{n - \dim(\mathrm{Tr}(C_{\boldsymbol{a}}))}$
     for the weighted dual weight moment
     $\lambda(C) = \sum_{w=0}^n B_w \left(\frac{q - 1}{q^m - 1}\right)^w$, the Markov lower bound
     $P_C \ge 1 - \frac{D}{(q - 1) q^{n - k m}}$ from $\lambda(C) \le q^{n - k m} + D$, the
     Meneghetti–Pellegrini–Sala identity relating $B_s$ to the generator submatrix rank counts
     $N_G(v, r)$, the submatrix rank bounds from Singleton defect $h$, and the upper bound
     $\lambda(C) \le q^{n - m k} + (q^{m h} - q^{-m k})$.
   - Theorem 1:
     $$P_C \ge 1 - \frac{1 - q^{-m(h + k)}}{(q - 1) q^{n - m(h + k)}},$$
     strict positivity $P_C > 0$ whenever $n \ge m(k + h)$ (equivalently
     $d \ge n(1 - 1/m) + 1$), and $P_C \ge 1/2$ for $(q, n) \ne (2, m(h + k))$.
   - Proposition 2 (Section 4): a random alternant code $\mathcal{A}_k(\boldsymbol{x}, \boldsymbol{a})$
     of length $n$, degree $k$, and extension degree $m$ over $\mathbb{F}_q$ ($m k \le n \le q^m$)
     attains minimal dimension $n - m k$ with probability at least
     $1 - \frac{1 - q^{-m k}}{(q - 1) q^{n - m k}}$.
4. **Functional and differential algebraic geometry codes (Sections 1 and 6)**:
   - Functional AG codes $C_L(D, G)$ and differential AG codes $C_\Omega(D, G)$ over an algebraic
     function field $K / \mathbb{F}_{q^m}$ at $n$ distinct rational places $P_1, \dots, P_n$
     ($D = P_1 + \dots + P_n$, $\deg(D) = n$) and a divisor $G$ with support disjoint from $D$,
     including Euclidean duality $C_\Omega(D, G) = C_L(D, G)^\perp$, the canonical divisor identity
     $C_\Omega(D, G) = C_L(D, W + D - G)$, the Riemann–Roch dimension estimates, the designed
     minimum distance bound $d(C_L(D, G)) \ge \delta_L = n - \deg(G)$, and the Singleton defect
     estimate $k + h \le \deg(G) + 1$.
   - Theorem 2: for $C = C_L(D, G)$ over $\mathbb{F}_{q^m}$ ($m > 1$) with
     $\deg(G) \le n / m - 1$,
     $$P_C \ge 1 - \frac{1 - q^{-m(\deg(G) + 1)}}{(q - 1) q^{n - m(\deg(G) + 1)}}.$$

## Section-to-Module Mapping

| Paper Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1 (Introduction, Theorem 1) | `Papers/arxiv_2309_00687/DefectBound.lean` | `maxTraceDimProb_ge_one_sub_of_singletonDefect`, `maxTraceDimProb_pos_of_mul_le_card`, `mul_finrank_add_singletonDefect_le_iff_minDist`, `one_half_le_maxTraceDimProb` |
| Section 1 (Introduction, Theorem 2) | `Papers/arxiv_2309_00687/AGCodes.lean` | `maxTraceDimProb_functionalAGCode_ge`, `maxTraceDimProb_functionalAGCode_ge_of_neg_one_le`, `maxTraceDimProb_functionalAGCode_pos` |
| Section 2 (Prerequisites from coding theory) | `Papers/arxiv_2309_00687/TraceCode.lean` | `traceCode`, `subfieldSubcode`, `multiplierCode`, `HasMaxTraceDim`, `euclideanDual_traceCode`, `card_sub_mul_le_finrank_subfieldSubcode`, `alternantCode`, `card_sub_mul_le_finrank_alternantCode` |
| Section 3 (Maximum trace dimension property, Lemmas 1–2) | `Papers/arxiv_2309_00687/TraceCode.lean` | `subcodeSupport_multiplierCode`, `generalizedHammingWeight_multiplierCode`, `hasMaxTraceDim_tfae`, `mul_le_generalizedHammingWeight_of_hasMaxTraceDim`, `MaxTraceDimConverseConjecture`, `maxTraceDimProb` |
| Section 3 (Examples, Lemmas 3–4, Proposition 1) | `Papers/arxiv_2309_00687/ExamplesAndSharpness.lean` | `randomMatrixFullRankProb`, `qPochhammerInfty`, `randomNonzeroVecLinIndepProb`, `maxTraceDimProb_repetitionCode`, `maxTraceDimProb_directSum`, `iteratedRepetitionCode`, `sharpnessCode`, `exists_code_singletonDefect_eq_and_maxTraceDimProb_eq_zero` |
| Section 4 (Dimension of random alternant codes, Proposition 2) | `Papers/arxiv_2309_00687/DefectBound.lean` | `alternantMinDimMultipliers_prob_ge`, `randomAlternantMinDimProb`, `randomAlternantMinDimProb_ge` |
| Section 5 (Proof of Theorem 1, Propositions 3–5) | `Papers/arxiv_2309_00687/DefectBound.lean` | `singletonDefect`, `dualWeightDist`, `lambdaMoment`, `submatrixRankCount`, `lambdaMoment_eq_avg_pow_codim`, `maxTraceDimProb_ge_of_lambdaMoment_le`, `sum_choose_mul_dualWeightDist_eq_sum_submatrixRankCount`, `lambdaMoment_eq_sum_submatrixRankCount`, `lambdaMoment_le_pow_add_sub` |
| Section 6 (Proof of Theorem 2, AG codes) | `Papers/arxiv_2309_00687/AGCodes.lean` | `evalAtRationalPlace`, `placeSumDivisor`, `functionalAGCode`, `differentialAGCode`, `differentialAGCode_eq_euclideanDual_functionalAGCode`, `degree_sub_genus_add_one_le_finrank_functionalAGCode`, `designedMinDist_le_hammingMinDist_functionalAGCode`, `finrank_add_singletonDefect_functionalAGCode_le`, `exists_f4_ratFunc_functionalAGCode_maxTraceDim` |
