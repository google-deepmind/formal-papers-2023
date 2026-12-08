# Applications of Ramanujan's Work on Eisenstein Series (`arXiv:2304.13978v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the mathematical definitions, propositions, lemmas, theorems, corollaries, remarks, and worked numerical examples of Masato Kobayashi, *"Applications of Ramanujan's work on Eisenstein series"*, `arXiv:2304.13978v2` (2023).

## Source & Attribution

- **Title**: *Applications of Ramanujan's work on Eisenstein series*
- **Author(s)**: Masato Kobayashi
- **Copyright**: Copyright © 2023 Masato Kobayashi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.13978 (`arXiv:2304.13978v2`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint `arXiv:2304.13978v2`. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope & Overview

All declarations in `Papers/arxiv-2304.13978/` reside in `namespace Papers.arxiv_2304_13978` and are exported via the umbrella module `Papers/arxiv_2304_13978/`. Every theorem in this formalization is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms, external megatheorems, or conditional conjecture hypotheses.

Minor typographical discrepancies in displayed auxiliary formulas and index conditions in `arXiv:2304.13978v2` (such as $\mathcal{Q} = z^4(1-x)$ vs. $z^4(1-x)^2$ in Proposition 2.8 and the shifted subscript $s - r$ and odd-$r+s$ parity in Theorem 2.17) are documented under [Formalization Notes](#formalization-notes) below alongside both their repaired theorems and compiling counterexamples.

## Module Structure

| Module | Paper Sections | Mathematical Content |
| :--- | :--- | :--- |
| `Papers/arxiv-2304.13978/DivisorSums.lean` | §1.1, §2.2, §3 | Real-weight (`realSigma`, `realAltSigma`, `realOddSignSigma`), integer-valued (`altSigma`, `oddSignSigma`), and rational-normalized (`sigmaNorm`, `altSigmaNorm`, `oddSignSigmaNorm`) divisor sums; analytic Lambert series on $\lVert q \rVert < 1$; parity decompositions and $2^m n$ multiplicativity. |
| `Papers/arxiv-2304.13978/EllipticEisenstein.lean` | §1.1, §1.3 (Fact 1.3) | Signed Bernoulli values $B_0, \dots, B_{14}$; unit-disc Eisenstein series `eisensteinSeriesDisk` and Ramanujan's $P, Q, R$; hypergeometric elliptic-modulus formulas on `ModularForm.ellipticDomain`; Ramanujan's differential system; $q$-Pochhammer and theta product bridges. |
| `Papers/arxiv-2304.13978/RamanujanQuotients.lean` | §2.1 (Theorems 2.2, 2.4) | Weighted pentagonal series $T_{2n}(q)$ (`ramanujanT`), Euler's pentagonal identity, and quotient formulas for $T_{2n}/T_0$ ($n = 1, 2, 3, 4$); weighted triangular series $F_n(q)$ (`triangularWeightedSeries`), Gauss–Jacobi cube identity, and quotient formulas for $F_{2n}/F_0$ ($n = 1, 2, 3, 4$). |
| `Papers/arxiv-2304.13978/HahnEisenstein.lean` | §2.2–§2.4 (Proposition 2.8, Lemma 2.14) | Hahn's Eisenstein-type series $\mathcal{P}, \mathcal{E}, \mathcal{Q}, \mathcal{R}$; $\mathcal{R} = \mathcal{E}\mathcal{Q}$ and $P, Q, R$ in terms of $\mathcal{P}, \mathcal{E}, \mathcal{Q}, \mathcal{R}$; elliptic-modulus evaluations and differential system for $q\mathcal{P}', q\mathcal{E}', q\mathcal{Q}', 8q\mathcal{R}'$; unsigned series $\psi_n(q)$ (`unsignedPsi`) and $\varepsilon_n(q)$ (`unsignedPentagonal`) and their differential recurrences. |
| `Papers/arxiv-2304.13978/TriangularPentagonal.lean` | §2.3–§2.4 (Theorem 2.10, Fact 2.13, Theorem 2.15) | Weighted-homogeneous integer polynomial representations and low-weight quotient formulas for $\psi_{2n}/\psi_0$ and $\varepsilon_{2n+1}/\varepsilon_1$; explicit $\psi_8/\psi_0$ formula and comparison; product and logarithmic-derivative formulas for $\varepsilon_1$; mixed bilinear relations among $\psi_0, \psi_2, \varepsilon_1, \varepsilon_3, T_0, T_2, F_0, F_2$. |
| `Papers/arxiv-2304.13978/LambertMoments.lean` | §2.4 | Lambert moment series $\Phi_{r,s}$ (`ramanujanPhi`) and $\widetilde{\Phi}_{r,s}$ (`altRamanujanPhi`), double-series and iterated Euler-operator forms, Ramanujan's six identities, weighted-homogeneous rational polynomiality for $1 \le r \le s$ (`exists_mvPolynomial_ramanujanPhi`), and general polynomiality for all $0 \le r \le s$ with $r + s$ odd (`exists_mvPolynomial_ramanujanPhi_of_le`). |
| `Papers/arxiv-2304.13978/HahnLambertMoments.lean` | §2.4 (Theorem 2.17, Corollary 2.18) | Hahn–Kobayashi's six explicit identities and weighted-homogeneous rational polynomiality for $\widetilde{\Phi}_{r,s}$, classical evaluations at $e^{-2\pi}$ and $-e^{-\pi}$, $E_{10} = QR$ and $E_{14} = Q^2 R$, and special values of $\widetilde{\Phi}_{r,s}(-e^{-\pi})$. |
| `Papers/arxiv-2304.13978/RamanujanPhiCounterexample.lean` | §2.4 | Proof of `ramanujanPhi_one_one_not_mvPolynomial` showing $\Phi_{1,1}(q) \notin \mathbb{Q}[P, Q, R]$ via $S$-inversion asymptotics and harmonic lower bounds. |
| `Papers/arxiv-2304.13978/Section24Counterexamples.lean` | §2.4 | Compiling counterexamples for the unshifted subscript $s$ in $\Phi_{r,s}$ and $\widetilde{\Phi}_{r,s}$, the parity condition "$r + s$ is even" ($\Phi_{1,1}$, $\widetilde{\Phi}_{0,2}$, $\widetilde{\Phi}_{1,1}$), the $r \ge 0$ weighted-homogeneity boundary ($\widetilde{\Phi}_{0,1}$), and the $-4$ factor in $Q(-e^{-\pi})$. |
| `Papers/arxiv-2304.13978/ConvolutionIdentities.lean` | §1.2 (Theorem 1.2), §3 (Theorems 3.1, 3.3, 3.8, Corollary 3.4) | Divisor-sum convolution formulas for $\sigma_7$, $\widetilde{\sigma}_5$, $5\sigma_3 - \widetilde{\sigma}_3$, and $7\sigma_5 + \widetilde{\sigma}_5$; odd-$n$ convolution formulas for $\sigma_3(n)$, $\sigma_5(n)$ (both modular and elliptic proofs), and $\sigma_7(n)$; worked numerical evaluations at $n = 3, 4, 5$. |
| `Papers/arxiv-2304.13978/ThetaEvaluations.lean` | §4 (Proposition 4.1, Lemmas 4.4, 4.6, 4.8, Theorems 4.5, 4.7, 4.9) | Cubic trisection $\psi(q) = \varepsilon(q^3) + q\psi(q^9)$ and $\psi(-q) = \varepsilon(-q^3) - q\psi(-q^9)$; Yi–Lee–Paek parameters $l_{k,n}$ and $l'_{k,n}$ and self-duality $l_{k,1} = 1$; radical-Gamma evaluations of $l'_{9,1}, l'_{9,4}, \psi(\pm e^{-3\pi}), \psi(e^{-6\pi}), \varepsilon(\pm e^{-\pi}), \varepsilon(e^{-2\pi})$; factorization $f(q, q^5) = \frac{\varepsilon(q)}{\varepsilon(q^2)}\psi(q^3)$ and closed-form value of $f(e^{-\pi}, e^{-5\pi})$. |

Supporting paper-independent background on analytic Ramanujan theta functions and Lambert series (`PaperLib.NumberTheory.QSeries.ThetaProduct`), Jacobi's quartic identity and imaginary-axis Dedekind eta (`PaperLib.NumberTheory.ModularForms.JacobiTheta.JacobiIdentity`), congruence-subgroup Sturm identities (`PaperLib.NumberTheory.ModularForms.CongruenceSturm`), and the complex elliptic modulus (`PaperLib.NumberTheory.ModularForms.EllipticModulus`) is developed in `PaperLib/NumberTheory/`.

## Formalization Notes

While formalizing `arXiv:2304.13978v2` (`main.tex`, compiled lines `1–2707`), we recorded seven minor typographical slips in displayed auxiliary formulas and index conditions. None affect the paper's main convolution sums or special-value theorems, whose statements hold verbatim. Below we document each discrepancy alongside its repaired Lean statement and a compiling counterexample on the paper's intended carriers inside `namespace Papers.arxiv_2304_13978`.

### 1. Section 2.2, Remark (2) — Weight $s = 1$ in the Odd-Divisor Formula for $\widehat{\sigma}$ (`main.tex`, lines 1484–1485)

* **Compiled source (`arXiv:2304.13978v2`, `main.tex:1484-1485`)**: Alongside $\widetilde{\sigma}_s(n) = \sum_{d \mid n,\, d\text{ odd}} d^s - \sum_{d \mid n,\, d\text{ even}} d^s$, the display writes
  $$\widehat{\sigma}(n) = \sum_{\substack{d \mid n \\ d\text{ odd}}} d^s.$$
* **Mathematical note**: By definition (`main.tex:1445,1452-1453`), $\widehat{\sigma}_s(n) = \sum_{d \mid n} (-1)^{n/d - 1} d^s$ and $\widehat{\sigma}(n) = \widehat{\sigma}_1(n)$. For $s = 1$, $\widehat{\sigma}_1(n) = \sum_{d \mid n,\, d\text{ odd}} d$ holds for every $n \ge 0$, whereas for $s \neq 1$ neither $\widehat{\sigma}_1(n)$ nor $\widehat{\sigma}_s(n)$ equals $\sum_{d \mid n,\, d\text{ odd}} d^s$ in general (for instance, at $s = 2$, $\widehat{\sigma}_1(3) = 4 \neq 10 = 1^2 + 3^2$, and $\widehat{\sigma}_2(2) = -1^2 + 2^2 = 3 \neq 1$).
* **Lean declarations (`Papers/arxiv-2304.13978/DivisorSums.lean`)**:
  * Repaired $s = 1$ theorems: `Papers.arxiv_2304_13978.oddSignSigma_one_eq_sum_odd`, `Papers.arxiv_2304_13978.realOddSignSigma_one_eq_sum_odd`.
  * Counterexample for $s = 2$: `Papers.arxiv_2304_13978.oddSignSigma_ne_sum_odd_pow_counterexample`.

### 2. Section 2.2, Proposition 2.8 — Missing Square on $(1 - x)^2$ in $\mathcal{Q}$ (`main.tex`, line 1513)

* **Compiled source (`arXiv:2304.13978v2`, `main.tex:1513`)**: Proposition 2.8 displays $\mathcal{Q} = z^4(1 - x)$, whereas fourteen lines later (`main.tex:1527`) the text writes the intended formula $\mathcal{Q}(q) = z^4(1 - x)^2$ (matching H. Hahn, *Rocky Mountain J. Math.* 37 (2007), p. 1595).
* **Mathematical note**: At $x = 1/2$ in the elliptic domain ($|x| < 1$, $q(1/2) = e^{-\pi}$, $|q| < 1$), $z(1/2) = {}_2F_1(1/2, 1/2; 1; 1/2) \neq 0$, so $\mathcal{Q}(q(1/2)) = \frac{1}{4} z(1/2)^4 \neq \frac{1}{2} z(1/2)^4 = z(1/2)^4(1 - 1/2)$.
* **Lean declarations (`Papers/arxiv-2304.13978/HahnEisenstein.lean`)**:
  * Repaired identity $\mathcal{Q}(q(x)) = z(x)^4(1 - x)^2$: `Papers.arxiv_2304_13978.hahnQ_ellipticNome`.
  * Counterexample at $x = 1/2 \in \mathrm{ellipticDomain}$: `Papers.arxiv_2304_13978.hahnQ_ellipticNome_ne_pow_four_mul_one_sub_counterexample`.

### 3. Section 2.3, Remark — $\mathcal{Q}'$ Written as $\mathcal{E}'$ (`main.tex`, line 1638)

* **Compiled source (`arXiv:2304.13978v2`, `main.tex:1638`)**: Comparing Ramanujan's and Hahn's differential systems, the display writes $24 q Q' = 8(PQ - R)$ beside $8 q \mathcal{E}' = 8(\mathcal{P}\mathcal{Q} - \mathcal{R})$.
* **Mathematical note**: By Proposition 2.8 and $\mathcal{R} = \mathcal{E}\mathcal{Q}$, one has $8 q \mathcal{Q}' = 8(\mathcal{P}\mathcal{Q} - \mathcal{R})$, whereas $8 q \mathcal{E}' = 4(\mathcal{E}\mathcal{P} - \mathcal{Q})$ has leading $q$-term $192 q$ while the displayed expression $8(\mathcal{P}\mathcal{Q} - \mathcal{R})$ has leading $q$-term $-128 q \neq 192 q$ on $|q| < 1$.
* **Lean declarations (`Papers/arxiv-2304.13978/TriangularPentagonal.lean`)**:
  * Repaired differential identities: `Papers.arxiv_2304_13978.eight_mul_q_mul_deriv_hahnQ` and `Papers.arxiv_2304_13978.eight_mul_q_mul_deriv_hahnE`.
  * Counterexample on $\lVert q \rVert < 1$: `Papers.arxiv_2304_13978.eight_mul_q_mul_deriv_hahnE_ne_counterexample`.

### 4. Section 2.4, Definitions of $\Phi_{r,s}$ and $\widetilde{\Phi}_{r,s}$ and Theorem 2.17 — Shifted Divisor Subscript $s - r$ and Index Conditions ($0 \le r \le s$ vs. $1 \le r \le s$, $r + s$ Odd) (`main.tex`, lines 1827–1833, 1844–1850, and 1872–1879)

* **Compiled source (`arXiv:2304.13978v2`, `main.tex:1827-1879`)**:
  1. Lines 1829–1833 write $\Phi_{r,s}(q) = \sum_{m, n = 1}^\infty m^r n^s q^{mn} \bigl(= (q \frac{d}{dq})^r \sum_{n=1}^\infty \sigma_s(n) q^n\bigr)$, and lines 1849–1850 define $\widetilde{\Phi}_{r,s}(q) = (q \frac{d}{dq})^r \sum_{n=1}^\infty \widetilde{\sigma}_s(n) q^n$.
  2. Line 1827 and the general polynomiality clause of Theorem 2.17 (line 1872) state the index conditions "$s \ge r \ge 0$, $r + s$ is even".
* **Mathematical note**:
  1. Grouping $mn = N$ in $\sum_{m, n = 1}^\infty m^r n^s q^{mn}$ yields $\sum_{N=1}^\infty N^r \sigma_{s-r}(N) q^N = (q \frac{d}{dq})^r \sum_{N=1}^\infty \sigma_{s-r}(N) q^N$ with shifted subscript $s - r$ (matching S. Ramanujan, *Trans. Cambridge Philos. Soc.* 22 (1916), §6), and analogously $\widetilde{\Phi}_{r,s}(q) = \sum_{n=1}^\infty n^r \widetilde{\sigma}_{s-r}(n) q^n = (q \frac{d}{dq})^r \sum_{n=1}^\infty \widetilde{\sigma}_{s-r}(n) q^n$. This shifted subscript satisfies the recurrence $(q \frac{d}{dq})\widetilde{\Phi}_{r,s} = \widetilde{\Phi}_{r+1,s+1}$ (`main.tex:1857`) and all six displayed formulas in Theorem 2.17 (`(1,2), (1,4), (1,6), (2,3), (2,5), (2,7)`), whereas the unshifted series $288 \sum_{n=1}^\infty n \sigma_2(n) q^n$ disagrees with $Q(q) - P(q)^2$ and $32 \sum_{n=1}^\infty n \widetilde{\sigma}_2(n) q^n$ disagrees with $\mathcal{P}(q)^2 - \mathcal{Q}(q)$ on $|q| < 1$.
  2. In Ramanujan (1916), Table II and in all six displayed examples of Theorem 2.17, the parity condition is $r + s$ **odd**, so that the target weight $r + s + 1$ is even and matches the generator weights. For $\Phi_{r,s}$ (`main.tex:1844-1845`, inhomogeneous polynomiality in $\mathbb{Q}[P, Q, R]$), the statement holds for **all** $0 \le r \le s$ with $r + s$ odd (since $\Phi_{0,1} = (1 - P)/24$ and $\Phi_{0,2k-1} = \frac{B_{2k}}{4k}(1 - E_{2k}) \in \mathbb{Q}[Q, R]$ for $k \ge 2$), while weighted homogeneity in $(P, Q, R)$ holds for $1 \le r \le s$ with $r + s$ odd; conversely, when $r + s$ is even (e.g. $(r, s) = (1, 1)$), $\Phi_{1,1}(q) = \sum_{n=1}^\infty n \sigma_0(n) q^n \notin \mathbb{Q}[P, Q, R]$. For $\widetilde{\Phi}_{r,s}$ in Theorem 2.17, the weighted-homogeneous expansion (`2i + 2j + 4k + 6l = r + s + 1`) holds for all $1 \le r \le s$ with $r + s$ odd, whereas when $r + s$ is even (e.g. $(r, s) = (0, 2)$ or $(1, 1)$, target weight $3$) every weighted-homogeneous polynomial of odd weight $3$ in weights $(2, 2, 4, 6)$ vanishes identically while $\widetilde{\Phi}_{r,s}'(0) = 1 \neq 0$, and at the boundary $r = 0$ with $r + s$ odd (e.g. $(r, s) = (0, 1)$, target weight $2$), $\widetilde{\Phi}_{0,1}(q) = (\mathcal{P}(q) - 1)/8$ carries the nonzero constant term $-1/8$ and cannot equal $c_0 \mathcal{P}(q) + c_1 \mathcal{E}(q)$ for any $c_0, c_1 \in \mathbb{Q}$ (as evaluation at $q = -e^{-\pi}$ would force $\pi \in \mathbb{Q}$).
* **Lean declarations (`Papers/arxiv-2304.13978/LambertMoments.lean`, `Papers/arxiv-2304.13978/HahnLambertMoments.lean`, `Papers/arxiv-2304.13978/RamanujanPhiCounterexample.lean`, and `Papers/arxiv-2304.13978/Section24Counterexamples.lean`)**:
  * Shifted-subscript definitions, double-series expansions, Euler recurrences, explicit identities, weighted-homogeneous polynomiality for $1 \le r \le s$ with `Odd (r + s)`, and general polynomiality of $\Phi_{r,s}$ for all $0 \le r \le s$ with `Odd (r + s)`: `Papers.arxiv_2304_13978.ramanujanPhi_eq_double_tsum`, `Papers.arxiv_2304_13978.altRamanujanPhi_eq_double_tsum`, `Papers.arxiv_2304_13978.ramanujanPhi_eq_iterated_eulerOp`, `Papers.arxiv_2304_13978.altRamanujanPhi_eq_iterated_eulerOp`, `Papers.arxiv_2304_13978.exists_mvPolynomial_ramanujanPhi`, `Papers.arxiv_2304_13978.exists_mvPolynomial_ramanujanPhi_of_le`, `Papers.arxiv_2304_13978.altRamanujanPhi_examples`, `Papers.arxiv_2304_13978.exists_mvPolynomial_altRamanujanPhi`.
  * Counterexamples: `Papers.arxiv_2304_13978.unshifted_ramanujanPhi_counterexample`, `Papers.arxiv_2304_13978.unshifted_altRamanujanPhi_counterexample`, `Papers.arxiv_2304_13978.ramanujanPhi_one_one_not_mvPolynomial`, `Papers.arxiv_2304_13978.altRamanujanPhi_even_sum_not_weightedHomogeneous`, `Papers.arxiv_2304_13978.altRamanujanPhi_one_one_not_weightedHomogeneous`, `Papers.arxiv_2304_13978.altRamanujanPhi_zero_one_not_weightedHomogeneous`.

### 5. Section 2.4, Proof of Corollary 2.18 — Missing Factor $-4$ in $Q(-e^{-\pi})$ (`main.tex`, line 1942)

* **Compiled source (`arXiv:2304.13978v2`, `main.tex:1942`)**: In the proof of Corollary 2.18, the auxiliary recall display writes
  $$Q(-e^{-\pi}) = -4 Q(e^{-2\pi}) = \frac{3\pi^2}{4\Gamma^8(\tfrac{3}{4})}.$$
* **Mathematical note**: Because $Q(e^{-2\pi}) = \frac{3\pi^2}{4\Gamma^8(3/4)} > 0$, multiplying by $-4$ gives $Q(-e^{-\pi}) = -4 Q(e^{-2\pi}) = -\frac{3\pi^2}{\Gamma^8(3/4)}$. Line 1935 already records the resulting value $\mathcal{Q}(-e^{-\pi}) = \frac{\pi^2}{\Gamma^8(3/4)}$ accurately (since $Q = 4\mathcal{E}^2 - 3\mathcal{Q}$ and $\mathcal{E}(-e^{-\pi}) = 0$), so all four identities in Corollary 2.18 hold as stated.
* **Lean declarations (`Papers/arxiv-2304.13978/HahnLambertMoments.lean` and `Papers/arxiv-2304.13978/Section24Counterexamples.lean`)**:
  * Repaired evaluations: `Papers.arxiv_2304_13978.ramanujanQ_exp_neg_two_pi`, `Papers.arxiv_2304_13978.ramanujanQ_neg_exp_neg_pi`, `Papers.arxiv_2304_13978.hahnPEQR_neg_exp_neg_pi`, `Papers.arxiv_2304_13978.altRamanujanPhi_cor_t5`.
  * Non-equality for the omitted $-4$ factor: `Papers.arxiv_2304_13978.ramanujanQ_neg_exp_neg_pi_ne`.

### 6. Section 3 — Weight-$s$ Prime-Power Factor $\sigma_s(2^m)$ (`main.tex`, lines 2143–2145)

* **Compiled source (`arXiv:2304.13978v2`, `main.tex:2143-2145`)**: For $N = 2^m n$ with $n$ odd, the motivating display writes
  $$\sigma_s(N) = \sigma_s(2^m n) = \sigma_s(2^m)\sigma_s(n) = (2^{m+1} - 1)\sigma_s(n).$$
* **Mathematical note**: Coprime multiplicativity $\sigma_s(2^m n) = \sigma_s(2^m)\sigma_s(n)$ holds for all weights $s$, while the geometric sum $\sigma_s(2^m) = \sum_{j=0}^m 2^{js}$ satisfies $(2^s - 1)\sigma_s(2^m) = 2^{s(m+1)} - 1$, simplifying to $2^{m+1} - 1$ when $s = 1$ (whereas for $s = 3, m = 1, n = 1$, $\sigma_3(2) = 9 \neq 3$).
* **Lean declarations (`Papers/arxiv-2304.13978/DivisorSums.lean`)**:
  * General-$s$ and $s = 1$ identities: `Papers.arxiv_2304_13978.sigma_two_pow_mul`, `Papers.arxiv_2304_13978.realSigma_two_pow_mul`, `Papers.arxiv_2304_13978.sigma_two_pow_geom`, `Papers.arxiv_2304_13978.sigma_one_two_pow_mul`, `Papers.arxiv_2304_13978.realSigma_one_two_pow_mul`.
  * Counterexample at $(s, m, n) = (3, 1, 1)$: `Papers.arxiv_2304_13978.sigma_two_pow_mul_ne_two_pow_sub_one_counterexample`.

### 7. Section 4, Proof of Theorem 4.7 — Omitted Factor $9^{1/4} = \sqrt{3}$ in Intermediate Display (`main.tex`, line 2609)

* **Compiled source (`arXiv:2304.13978v2`, `main.tex:2609`)**: For $k = 9, n = 4$, and $q = e^{-2\pi/3}$, the proof of Theorem 4.7 writes $\varepsilon(q^3) = (l'_{9,4} - 1) q \psi(q^9)$ (compare `main.tex:2546` in the proof of Theorem 4.5, which writes $(l'_{9,1} 9^{1/4} - 1) q \psi(q^9)$). Similarly, the section's introductory sentence (`main.tex:2436`) writes $\varepsilon_0(e^{2\pi})$ in prose for $\varepsilon_0(e^{-2\pi})$.
* **Mathematical note**: By the definition $l'_{9,4} = \frac{\psi(q)}{9^{1/4} q \psi(q^9)}$ (`main.tex:2489`), the identity is $\varepsilon(q^3) = (9^{1/4} l'_{9,4} - 1) q \psi(q^9) = (\sqrt{3}\,l'_{9,4} - 1) q \psi(q^9)$. Because $\sqrt{3}\,l'_{9,4} - 1 = 2 + \sqrt{3} + \frac{1}{2}(\sqrt{2} + \sqrt{6}) 3^{3/4}$ is the exact numerator printed in Theorem 4.7 (`main.tex:2596-2603`), Theorem 4.7 itself holds verbatim.
* **Lean declarations (`Papers/arxiv-2304.13978/ThetaEvaluations.lean`)**:
  * Theorem 4.7 (proved verbatim): `Papers.arxiv_2304_13978.unsignedPentagonal_zero_exp_neg_two_pi`.
  * Non-equality for the unscaled intermediate step: `Papers.arxiv_2304_13978.unsignedPentagonal_zero_exp_neg_two_pi_ne_unscaled`.
