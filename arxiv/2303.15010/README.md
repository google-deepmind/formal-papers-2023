# $p$-adic Valuation of Harmonic Sums and Their Connections with Wolstenholme Primes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

* **Authors**: Leonardo Carofiglio, Luigi De Filpo, Alessandro Gambini
* **Source**: *Indian Journal of Pure and Applied Mathematics* (2023), `arXiv:2303.15010v1` (`10.1007/s13226-023-00387-1`)
* **Package modules**: `Papers/arxiv_2303_15010/` (`Papers.arxiv_2303_15010`)

## Source & Attribution

- **Title**: *$p$-adic valuation of harmonic sums and their connections with Wolstenholme primes*
- **Author(s)**: Leonardo Carofiglio, Luigi De Filpo, Alessandro Gambini
- **Copyright**: Copyright © 2023 Leonardo Carofiglio, Luigi De Filpo, Alessandro Gambini (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.15010 (`arXiv:2303.15010`); DOI: https://doi.org/10.1007/s13226-023-00387-1; Indian Journal of Pure and Applied Mathematics, 1-12 (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Foundations

This directory contains a complete, `sorry`-free Lean 4 formalization of `arXiv:2303.15010v1` in
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms,
unproved hypotheses, or imported megatheorems. All declarations are isolated inside
`namespace Papers.arxiv_2303_15010`. Every definition, lemma, proposition, theorem, corollary,
numerical valuation table, and benchmark in the compiled source is formalized directly over
Mathlib's harmonic numbers (`harmonic : ℕ → ℚ`), Bernoulli numbers (`bernoulli : ℕ → ℚ`), and
rational $p$-adic valuations (`padicValRat : ℕ → ℚ → ℤ`).

Three statement discrepancies in `arXiv:2303.15010v1` (the $1 - e^t$ denominator sign in
Definition 2.2 and the piecewise threshold rearrangements $\frac{M}{3} + 1$ and
$\frac{M + 1}{3} + 1$ in Theorems 2.5(3) and 2.6(3)) are documented in [Formalization Notes](#formalization-notes)
together with compiling counterexamples/disproofs and the repaired statements matching the proofs in
Sections 4.1–4.2.

## Section-to-Module Mapping

| Paper section (`arXiv:2303.15010v1`) | Lean module | Main formalized content |
| :--- | :--- | :--- |
| Section 1: Introduction and general setting | `HarmonicDescent.lean`, `ElevenAdicBenchmark.lean`, `WolstenholmeBenchmark.lean` | Eswarathasan–Levine set $J_p$ (`Papers.arxiv_2303_15010.harmonicDivisibleSet`), harmonic primes (`Papers.arxiv_2303_15010.IsHarmonicPrime`), $J_2 = \emptyset$, $J_3 = \{2, 7, 22\}$, $\{p - 1, p(p - 1), p^2 - 1\} \subseteq J_p$ ($p \ge 5$), $J_5 = \{4, 20, 24\}$ (`isHarmonicPrime_five`), Boyd's $(p, n) = (11, 848)$ benchmark $\nu_{11}(H(848)) = 3$, and the Wolstenholme prime benchmark $(p, n) = (16843, 16842)$ (`isWolstenholmePrime_16843`, `padicValRat_16843_harmonic_16842`) |
| Section 2: Results (Lemma 2.1, Table 1, Definitions 2.2–2.3, Proposition 2.4, Theorems 2.5–2.6) | `PadicCongruences.lean`, `HarmonicDescent.lean`, `PowerSumFormula.lean`, `MainTheorems.lean`, `ElevenAdicBenchmark.lean`, `WolstenholmeBenchmark.lean` | Valuation descent $\nu_p(H(pn)) = \nu_p(H(n)) - 1$ for $\nu_p(H(n)) \le 2$, the $5$-adic valuation table, Bernoulli generating function, Wolstenholme primes (`Papers.arxiv_2303_15010.IsWolstenholmePrime`) and Gardiner's characterization $p \mid \mathrm{num}(B_{p-3}) \iff p^3 \mid \mathrm{num}(H(p - 1))$, unconditional non-vacuity witnesses at $(11, 848)$ and $(16843, 16842)$, and the three-regime prime-power classifications for non-Wolstenholme and Wolstenholme primes |
| Section 3: Setting the problem and formulas for $H(p^m n)$ (Propositions 3.1–3.2, Lemma 3.3, Corollary 3.4, Proposition 3.5, Lemmas 3.6–3.8, Theorem 3.9, Corollary 3.10, Theorem 3.11) | `PadicCongruences.lean`, `HarmonicDescent.lean`, `PowerSumFormula.lean` | Rational $p$-adic Big-$O$ relation `Papers.arxiv_2303_15010.PadicBigO`, fraction and modular-inverse congruences, shifted modulo-$p$ congruence $H(pn + k) = H(n)/p + H(k) + O(p)$ and zero-valuation index preservation, $H(pn) = H(n)/p + O(p^2)$, $H(p^2 n) = H(n)/p^2 + O(p)$, Clausen–von Staudt theorem, and the modulo-$p$ Bernoulli expansion of $H(p^m n)$ |
| Section 4: Proofs of Theorems 2.5 and 2.6 (Theorem 4.1) | `PadicCongruences.lean`, `PowerSumFormula.lean`, `MainTheorems.lean` | Kummer's congruence for $B_a / a$ modulo $p$, exact and lower-bound valuations of the Bernoulli double sum `Papers.arxiv_2303_15010.harmonicPrimePowSum`, and proofs of Theorems 2.5 and 2.6 |
| Section 5: Conclusions and further developments | `MainTheorems.lean` | Infinitude of $J_p$ (`(harmonicDivisibleSet p).Infinite`) under case (2) of Theorem 2.5 or Theorem 2.6 |

## Formalization Notes

Statement discrepancies identified while formalizing Leonardo Carofiglio, Luigi De Filpo, and
Alessandro Gambini, *$p$-adic valuation of harmonic sums and their connections with Wolstenholme
primes*, Indian Journal of Pure and Applied Mathematics (2023), `arXiv:2303.15010v1`
(`main.tex`).

### 1. Denominator Sign in the Bernoulli Generating Function (Section 2, Definition 2.2)

* **Compiled source location (`arXiv:2303.15010v1`)**: `main.tex`,
  Section 2, Definition 2.2, lines 185–190.
* **Discrepancy**: Definition 2.2 writes the exponential generating function of the Bernoulli
  numbers as
  $$\frac{t}{1 - e^t} = \sum_{k=0}^{\infty} B_k \frac{t^k}{k!}$$
  rather than $\frac{t}{e^t - 1} = \sum_{k=0}^{\infty} B_k \frac{t^k}{k!}$. Replacing $e^t - 1$ by
  $1 - e^t$ negates every coefficient ($b_0 = -1$, $b_1 = 1/2$, $b_2 = -1/6$). Under $b_2 = -1/6$,
  the Clausen–von Staudt sum in Theorem 3.9 (line 392) at $n = 1$ evaluates to
  $-1/6 + 1/2 + 1/3 = 2/3 \notin \mathbb{Z}$, and Faulhaber's power-sum identity in equation `(2)`
  (lines 511–521) likewise uses the standard Bernoulli signs ($B_0 = 1$, $B_1 = -1/2$,
  $B_2 = 1/6$).
* **Lean counterexample**: `Papers.arxiv_2303_15010.negatedBernoulli_clausen_vonStaudt_counterexample` in
  `Papers/arxiv-2303.15010/PadicCongruences.lean` proves that any rational sequence `bSeq`
  satisfying $\left(\sum_{k=0}^\infty \frac{b_k}{k!} X^k\right)(1 - e^X) = X$ in
  $\mathbb{Q}\llbracket X \rrbracket$ has $b_2 = -1/6$, so its Clausen–von Staudt expression at
  $2n = 2$ does not lie in $\mathbb{Z}$.
* **Repaired statement**: All Bernoulli declarations use Mathlib's `bernoulli`, whose generating
  function $\left(\sum_{k=0}^\infty \frac{B_k}{k!} X^k\right)(e^X - 1) = X$ is verified in
  `Papers.arxiv_2303_15010.bernoulli_generating_function` (`Papers/arxiv-2303.15010/PadicCongruences.lean`).

### 2. Piecewise Cutoff Rearrangement in Theorem 2.5(3) (Non-Wolstenholme Primes)

* **Compiled source location (`arXiv:2303.15010v1`)**: `main.tex`,
  Section 2, Theorem 2.5(3), lines 209–219; cf. Section 4.1, lines 701–718.
* **Discrepancy**: Under the assumptions that $p \ge 5$ is a non-Wolstenholme prime, $p \nmid n$,
  $\nu_p(H(n)) = 3$, and $\exists m \in \mathbb{N}$ with $\nu_p(H(p^m n)) \le 2$, the proof in
  Section 4.1 (lines 713–716) establishes three relations relative to the unique $M \in \mathbb{N}$
  with $\nu_p(H(p^M n)) = 0$:
  1. if $3j + 3 > M$, then $\nu_p(H(p^j n)) = M - j$;
  2. if $\nu_p(H(p^j n)) > M - j$, then $3j + 3 = M$;
  3. if $3j + 3 \le M$ and $\nu_p(H(p^j n)) \le M - j$, then $\nu_p(H(p^j n)) = 2j + 3$.

  Isolating $j$ in $3j + 3 \le M$ gives $j \le \frac{M}{3} - 1$. When summarizing these bullets in
  Theorem 2.5(3) (lines 211–218), the display prints the cutoff $m \le \frac{M}{3} + 1$ versus
  $m > \frac{M}{3} + 1$, and writes equality $\nu_p(H(p^m n)) = 2m + 3$ at the boundary
  $3m + 3 = M$ (where ultrametricity yields $\nu_p(H(p^m n)) \ge 2m + 3 = M - m$, with equality
  whenever $M = 3$ or $\nu_p(H(p^m n)) \le M - m$).
* **Lean counterexamples**:
  * **Concrete witness at $(p, n) = (11, 848)$**: Section 1 (line 136) notes Boyd's occurrence
    $\nu_{11}(H(848)) = 3$. In `Papers/arxiv-2303.15010/ElevenAdicBenchmark.lean`,
    `Papers.arxiv_2303_15010.nonWolstenholme_printed_threshold_counterexample` (together with
    `Papers.arxiv_2303_15010.nonWolstenholme_printed_threshold_counterexample_all_nat`) proves that $11 \ge 5$
    is a non-Wolstenholme prime (`B_8 = -1/30`), $11 \nmid 848$, $\nu_{11}(H(848)) = 3$, and
    $\nu_{11}(H(11^m \cdot 848)) = 3 - m$ for every $m \in \mathbb{N}$, so $M = 3$ is the unique
    exponent with $\nu_{11}(H(11^M \cdot 848)) = 0$. At $M = 3$, the printed cutoff is
    $\frac{M}{3} + 1 = 2$, so at $m = 1$ (and $m = 2$) the printed formula asserts
    $\nu_{11}(H(11^m \cdot 848)) = 2m + 3$, contradicting $\nu_{11}(H(11 \cdot 848)) = 2 \ne 5$.
  * **General refutation**: `Papers.arxiv_2303_15010.not_nonWolstenholme_printed_threshold_of_hypotheses` in
    `Papers/arxiv-2303.15010/MainTheorems.lean` proves that no pair $(p, n)$ satisfying the
    hypotheses of Theorem 2.5(3) can satisfy the printed cutoff at $m = \lfloor M / 3 \rfloor + 1$.
* **Repaired statement**: `Papers.arxiv_2303_15010.exists_padicValRat_harmonic_prime_pow_mul_of_nonWolstenholme`
  (and the $M = 3$ specialization `Papers.arxiv_2303_15010.padicValRat_harmonic_prime_pow_mul_of_cube_eq_zero`)
  in `Papers/arxiv-2303.15010/MainTheorems.lean`.

### 3. Piecewise Cutoff Rearrangement in Theorem 2.6(3) (Wolstenholme Primes)

* **Compiled source location (`arXiv:2303.15010v1`)**: `main.tex`,
  Section 2, Theorem 2.6(3), lines 228–237; cf. Section 4.2, lines 765–802.
* **Discrepancy**: For a Wolstenholme prime $p$ with $\nu_p(H(n)) \ge 4$ and $\exists m \in
  \mathbb{N}$ satisfying $\nu_p(H(p^m n)) \le 3$, the proof in Section 4.2 (lines 797–801)
  establishes $\nu_p(H(p^j n)) = M - j$ when $M < 3j + 4$ and $\nu_p(H(p^j n)) \ge 2j + 4$ when
  $M \ge 3j + 4$. Solving $3m + 4 \le M$ for $m$ yields $m \le \frac{M - 1}{3} - 1 = \frac{M - 4}{3}$
  rather than the printed cutoff $m \le \frac{M + 1}{3} + 1 = \frac{M + 4}{3}$ on lines 232–233.
* **Lean disproof**: As noted in Section 1 (line 136), Boyd conjectured that no pair $(n, p)$
  satisfies $\nu_p(H(n)) \ge 4$, and no numerical example with $\nu_p(H(n)) \ge 4$ is known.
  `Papers.arxiv_2303_15010.not_wolstenholme_printed_threshold_of_hypotheses` in
  `Papers/arxiv-2303.15010/MainTheorems.lean` proves unconditionally that for *every* Wolstenholme
  prime $p$ and $n \in \mathbb{N}$ satisfying $\nu_p(H(n)) \ge 4$ and $\exists m \in \mathbb{N}$
  with $\nu_p(H(p^m n)) \le 3$, evaluating at $m = \lfloor M / 3 \rfloor + 1 \ge 2$ refutes the
  printed cutoff $m \le \frac{M + 1}{3} + 1$.
* **Repaired statement**:
  `Papers.arxiv_2303_15010.exists_padicValRat_harmonic_prime_pow_mul_of_isWolstenholmePrime` in
  `Papers/arxiv-2303.15010/MainTheorems.lean`.
