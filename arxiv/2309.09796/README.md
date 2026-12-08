# On a conjecture of Ramírez Alfonsín and Skałba II (`arXiv:2309.09796v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of Yuchen Ding, Wenguang Zhai, and Lilu Zhao, *"On a conjecture of Ramírez Alfonsín and Skałba II"* (`arXiv:2309.09796v2`), proved entirely in Lean with standard axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero external megatheorems or conditional hypotheses.

## Formalization Notes

This document records three statement discrepancies in intermediate Equation `(5.2)` (, `main.tex` lines 482–487) of Yuchen Ding, Wenguang Zhai, and Lilu Zhao, *"On a conjecture of Ramírez Alfonsín and Skałba II"* (`arXiv:2309.09796v2`). All three discrepancies are local to the intermediate `+ O(1)` remainder notation in Equation `(5.2)`: each remainder is sharply bounded in absolute value by $O((\log g_{c,d})^2)$ (concretely $\le 5(\log g_{c,d})^2$ whenever $(c, d) \neq (2, 3)$), which is absorbed into $O(g_{c,d}\exp(-\kappa_5\sqrt{\log g_{c,d}}))$ in Equation `(5.3)` and leaves Theorem 1.1, Theorem 1.2, and Corollary 1.1 completely unaffected.

---

### 1. Non-Coprime Representable Prime Powers in Equation `(5.2)`, First Equality (`main.tex` line 484, `arXiv:2309.09796v2`)

- **Source location**: `main.tex`, Section 5, Equation , line 484 (`arXiv:2309.09796v2`), adapting the corresponding display on p. 299 of Y. Ding, *J. Number Theory* **245** (2023), 292–302:

  $$\psi_{c,d} = \sum_{\substack{1 \le y \le c \\ (y, c) = 1}} \sum_{\substack{n \equiv dy \pmod c \\ dy \le n \le g}} \Lambda(n) + O(1).$$

- **Mathematical note**: In Ding's earlier unweighted prime sum, only primes $p \mid c$ were omitted when restricting to residue classes $dy \pmod c$ with $\gcd(y, c) = 1$, contributing at most $O(\log c)$ (or $O(1)$ primes when $c$ is fixed). For the von Mangoldt sum $\psi_{c,d}$, the difference between $\psi_{c,d}$ and the double sum on line 484 is the exact nonnegative sum (`Papers.arxiv_2309_09796.vonMangoldtRepSum_sub_sumEq52Step1`)

  $$\psi_{c,d} - \mathrm{sumEq52Step1}(c, d) = \sum_{\substack{1 \le n \le g_{c,d} \\ \gcd(n, c) > 1,\, n = cx + dy}} \Lambda(n),$$

  which includes all prime powers $p^j \le g_{c,d}$ ($j \ge 1$) of primes $p \mid c$ (each representable as $c \cdot (p^j / c) + d \cdot 0$ once $p \parallel c$ or $c = p$). Under the paper's standing assumptions $1 < c < d$, $\gcd(c, d) = 1$, $c$ arbitrarily large, and $c \le (\log g_{c,d})^{43}$, choosing a prime $c = p \ge \max(C_0, 3)$ and $d = p^k + 1$ with $k$ large gives $p^j \le g_{p,d}$ for all $1 \le j \le k$, so the omitted sum is at least $k \log p$, which is unbounded (`+ O(1)` does not hold uniformly).
- **Lean counterexample**: `Papers.arxiv_2309_09796.erratum_eq5_2_line484_not_O1` in `Papers/arxiv_2309_09796/Errata.lean`.
- **Formalized statement**: `Papers.arxiv_2309_09796.abs_vonMangoldtRepSum_sub_sumEq52Step1_le` proves $|\psi_{c,d} - \mathrm{sumEq52Step1}(c, d)| \le 5(\log g_{c,d})^2$ for all coprime $1 < c < d$ with $(c, d) \neq (2, 3)$.

---

### 2. Boundary Multiples $\Lambda(dy)$ in Equation `(5.2)`, Second Equality (`main.tex` line 485, `arXiv:2309.09796v2`)

- **Source location**: `main.tex`, Section 5, Equation , line 485 (`arXiv:2309.09796v2`):

  $$\sum_{\substack{1 \le y \le c \\ (y, c) = 1}} \sum_{\substack{n \equiv dy \pmod c \\ dy \le n \le g}} \Lambda(n) + O(1) = \sum_{\substack{1 \le y \le c \\ (y, c) = 1}} \bigl(\psi(g; c, dy) - \psi(dy; c, dy)\bigr) + O(1).$$

- **Mathematical note**: Because $\psi(N; q, m) = \sum_{n \le N,\, n \equiv m \pmod q} \Lambda(n)$ includes the upper endpoint $n = dy$ when $N = dy$, subtracting $\psi(dy; c, dy)$ from $\psi(g; c, dy)$ drops $\Lambda(dy)$ whenever $dy \le g_{c,d}$ and also subtracts $\Lambda(d(c - 1))$ at $y = c - 1$ (where $d(c - 1) = g_{c,d} + c > g_{c,d}$ is the unique integer in $(g_{c,d}, d(c - 1)]$ congruent to $d(c - 1) \pmod c$). Consequently, the exact difference between the two sums (`Papers.arxiv_2309_09796.sumEq52Step1_sub_sumEq52Step2`) is

  $$\mathrm{sumEq52Step1}(c, d) - \mathrm{sumEq52Step2}(c, d) = \sum_{\substack{1 \le y \le c \\ (y, c) = 1}} \Lambda(dy).$$

  For any $c \ge \max(C_0, 2)$ and any sufficiently large prime $d$ coprime to $c$ with $c \le (\log g_{c,d})^{43}$, the $y = 1$ term alone contributes $\Lambda(d) = \log d$, which grows without bound as $d \to \infty$.
- **Lean counterexample**: `Papers.arxiv_2309_09796.erratum_eq5_2_line485_not_O1` in `Papers/arxiv_2309_09796/Errata.lean`.
- **Formalized statement**: `Papers.arxiv_2309_09796.sum_coprime_vonMangoldt_mul_le` and `Papers.arxiv_2309_09796.abs_sumEq52Step1_sub_sumEq52Step2_le` prove $\sum_{1 \le y \le c,\, (y, c)=1} \Lambda(dy) \le \log(cd) \le 5(\log g_{c,d})^2$ for all coprime $1 < c < d$ with $(c, d) \neq (2, 3)$.

---

### 3. Cumulative Remainder Between $\psi_{c,d}$ and Line 486 of Equation `(5.2)` (`main.tex` line 486, `arXiv:2309.09796v2`)

- **Source location**: `main.tex`, Section 5, Equation , line 486 (`arXiv:2309.09796v2`):

  $$\psi_{c,d} = \psi(g) - \sum_{\substack{1 \le y \le c \\ (y, c) = 1}} \psi(dy; c, dy) + O(1).$$

- **Mathematical note**: Replacing $\sum_{1 \le y \le c,\, (y, c)=1} \psi(g_{c,d}; c, dy)$ by $\psi(g_{c,d})$ adds back all prime powers $n \le g_{c,d}$ not coprime to $c$ (cancelling the representable ones omitted on line 484, while introducing the non-representable ones). The exact difference (`Papers.arxiv_2309_09796.sumEq52Step3_sub_vonMangoldtRepSum`) is therefore

  $$\Bigl(\psi(g_{c,d}) - \sum_{\substack{1 \le y \le c \\ (y, c) = 1}} \psi(dy; c, dy)\Bigr) - \psi_{c,d} = \sum_{\substack{1 \le n \le g_{c,d} \\ \gcd(n, c) > 1,\, n \neq cx + dy}} \Lambda(n) - \sum_{\substack{1 \le y \le c \\ (y, c) = 1}} \Lambda(dy).$$

  Taking $c = 2p$ for a prime $p \ge \max(C_0, 5)$ and $d = 2^{3(p - 1)s} + 1$ with $s$ large gives $\gcd(c, d) = 1$, $c \le (\log g_{c,d})^{43}$, $\Lambda(dy) = 0$ for all $y \ge 1$ (since $d = a^3 + 1$ is not a prime power), and $2^\alpha < d$ non-representable as $2px + dy$ for every $1 \le \alpha \le 3(p - 1)s$, so the discrepancy is at least $3(p - 1)s \log 2$, which is unbounded.
- **Lean counterexample**: `Papers.arxiv_2309_09796.erratum_eq5_2_line486_not_O1` in `Papers/arxiv_2309_09796/Errata.lean`.
- **Formalized statement**: `Papers.arxiv_2309_09796.abs_sumEq52Step3_sub_vonMangoldtRepSum_le` proves that the exact difference on line 486 has absolute value at most $5(\log g_{c,d})^2$ for all coprime $1 < c < d$ with $(c, d) \neq (2, 3)$, which immediately suffices for Equations `(5.3)` and Corollary 1.1.

## Source & Attribution

- **Title**: *On a conjecture of Ramírez Alfonsín and Skałba II*
- **Authors**: Yuchen Ding, Wenguang Zhai, and Lilu Zhao
- **Copyright**: Copyright © 2023 Yuchen Ding, Wenguang Zhai, and Lilu Zhao (retained under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2309.09796](https://arxiv.org/abs/2309.09796) (formalized version: `arXiv:2309.09796v2`, 18 September 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`, [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/), legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is licensed under `CC BY 4.0` without warranties or representations of any kind (see Section 5, *Disclaimer of Warranties and Limitation of Liability*, of [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: All Lean 4 modules (`Papers/arxiv_2309_09796/` and `Papers/arxiv_2309_09796/*.lean`) together with `README.md` constitute an AI-generated formalization adapted from `arXiv:2309.09796v2`, translating the informal mathematical definitions, lemmas, propositions, theorems, and corollary into machine-checked Lean 4 declarations and proofs (with minor logarithmic boundary-term repairs for Equation `(5.2)` documented in `## Formalization Notes`). No endorsement by, or affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope & Overview

For relatively prime integers $1 < c < d$, let $g_{c,d} = cd - c - d$ denote Sylvester's Frobenius number (the largest integer not representable in the form $cx + dy$ with $x, y \in \mathbb{Z}_{\ge 0}$), and let $\pi_{c,d}$ denote the number of primes $p \le g_{c,d}$ representable as $cx + dy$ ($x, y \in \mathbb{Z}_{\ge 0}$). Ramírez Alfonsín and Skałba (2020) conjectured that

$$\pi_{c,d} \sim \frac{1}{2}\pi(g_{c,d}) \quad (c \to \infty).$$

Ding, Zhai, and Zhao resolve this conjecture unconditionally by combining the Hardy–Littlewood circle method for $c \ge (\log g_{c,d})^{43}$ with arithmetic-progression reduction and the Siegel–Walfisz theorem for $c \le (\log g_{c,d})^{43}$:

1. **Large-$c$ regime ($c \ge (\log g_{c,d})^{43}$)**: Setting $Q = \lfloor (\log g_{c,d})^{14} \rfloor$, the unit interval is partitioned (up to $1$-periodicity) into Farey major arcs $\mathfrak{M}(Q)$ and minor arcs $\mathfrak{m}(Q)$. On $\mathfrak{m}(Q)$, Vinogradov's prime exponential sum bound combined with the $L^1$ mean-value bound $\int_0^1 |h(-\alpha)|\,d\alpha \ll (\log g_{c,d})^2$ yields Proposition 3.1. On $\mathfrak{M}(Q)$, the principal arc $a = q = 1$ reduces via Abel summation and the Prime Number Theorem to Sylvester's half-count $(g_{c,d} + 1)/2$, while coprimality $\gcd(c, d) = 1$ forces $|h(-a/q - \theta)| \ll qd$ on all higher-denominator arcs $2 \le q \le Q < c^{1/3}$, giving Proposition 4.2 and $\psi_{c,d} = \frac{1}{2}g_{c,d} + O(g_{c,d} / \log g_{c,d})$.
2. **Small-$c$ regime ($c \le (\log g_{c,d})^{43}$)**: Grouping representable integers coprime to $c$ by residue classes $dy \pmod c$ ($1 \le y \le c$, $\gcd(y, c) = 1$) reduces $\psi_{c,d}$ up to $O((\log g_{c,d})^2)$ prime-power and endpoint corrections (see `## Formalization Notes`) to $\psi(g_{c,d}) - \sum_{(y, c)=1} \psi(dy; c, dy)$, which is evaluated via the classical Siegel–Walfisz theorem and the Prime Number Theorem to yield $\psi_{c,d} = \frac{1}{2}g_{c,d} + O(g_{c,d}/c + g_{c,d}\exp(-\kappa_5\sqrt{\log g_{c,d}}))$.
3. **Unweighted prime transition**: Combining both regimes proves Theorem 1.2 ($\psi_{c,d} \sim g_{c,d}/2$) and Corollary 1.1, and partial summation with Chebyshev estimates transitions from $\psi_{c,d}$ through $\vartheta_{c,d}$ to Theorem 1.1 ($\pi_{c,d} \sim \frac{1}{2}\pi(g_{c,d})$ as $c \to \infty$), establishing Conjecture 1.1 (`Papers.arxiv_2309_09796.ramirezAlfonsinSkalbaConjecture`).

Every definition, lemma, proposition, theorem, and corollary in `arXiv:2309.09796v2` is formalized in Lean with standard axioms only (`propext`, `Classical.choice`, `Quot.sound`).

## Module Structure & Source Mapping

All paper-specific declarations reside in `namespace Papers.arxiv_2309_09796` under `Papers/arxiv_2309_09796/`:

| Module | Source Section (`arXiv:2309.09796v2`) | Key Formalized Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_09796/Defs.lean` | Sections 1–2 (, –) | `frobeniusBound`, `isRep`, `repFinset`, `sylvester_symm_iff`, `two_mul_card_repFinset`, `primeRepCount`, `vonMangoldtRepSum`, `primeThetaRepSum`, `apVonMangoldtSum`, `RamirezAlfonsinSkalbaConjecture`, `frobeniusPrimeExpSum`, `frobeniusPairExpSum`, `majorArcs`, `minorArcs`, `vonMangoldtRepSum_eq_major_add_minor`, `integral_majorArcs_eq_sum` |
| `Papers/arxiv_2309_09796/MinorArcs.lean` | Section 3 | `sSup_norm_frobeniusPrimeExpSum_minorArcs_le`, `integral_expSumCap_mul_le`, `integral_norm_frobeniusPairExpSum_le`, `norm_integral_minorArcs_le` |
| `Papers/arxiv_2309_09796/MajorArcs.lean` | Section 4 (–, ) | `majorExpSum`, `exists_norm_frobeniusPrimeExpSum_sub_majorExpSum_le`, `exists_norm_integral_one_sub_half_frobeniusBound_le`, `norm_sum_majorArcs_ge_two_le`, `exists_norm_integral_majorArcs_sub_half_le` |
| `Papers/arxiv_2309_09796/Errata.lean` | Section 5 (, lines 481–487) | `sumEq52Step1`, `sumEq52Step2`, `sumEq52Step3`, exact difference identities, `erratum_eq5_2_line484_not_O1`–`erratum_eq5_2_line486_not_O1`, repaired $5(\log g_{c,d})^2$ bounds `abs_vonMangoldtRepSum_sub_sumEq52Step1_le`, `abs_sumEq52Step1_sub_sumEq52Step2_le`, `abs_sumEq52Step3_sub_vonMangoldtRepSum_le` |
| `Papers/arxiv_2309_09796/SiegelWalfisz.lean` | Section 5 (, lines 488–500) | `exists_primitive_zero_free_siegel`, `exists_norm_psiTwist_primitive_le_siegelWalfisz`, `exists_abs_apVonMangoldtSum_sub_le_siegelWalfisz`, `sum_coprime_Icc_eq`, `exists_abs_sum_coprime_apVonMangoldtSum_sub_mul_half_le`, `exists_abs_vonMangoldtRepSum_sub_half_le_of_le_log_rpow` |
| `Papers/arxiv_2309_09796/Asymptotics.lean` | Sections 1 & 5 (, , –, , ) | `exists_abs_vonMangoldtRepSum_sub_half_le_of_log_rpow_le`, `vonMangoldtRepSum_asymptotic`, `primeRepCount_eq_primeThetaRepSum_div_log_add_integral`, `integral_primeThetaRepSum_div_log_sq_le`, `abs_primeThetaRepSum_sub_vonMangoldtRepSum_le`, `primeRepCount_asymptotic`, `ramirezAlfonsinSkalbaConjecture`, `sum_coprime_apVonMangoldtSum_asymptotic` |
