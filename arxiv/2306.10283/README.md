# Zeros of Ramanujan-type Polynomials (`arXiv:2306.10283v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Bibekananda Maji and Tithi Sarkar, *Zeros of Ramanujan-type Polynomials*
(`arXiv:2306.10283v1`). The paper's main result — Theorem 1.2
(`Papers.arxiv_2306_10283.ramanujanTypePoly_zeros`) — and its prime specialization resolving
Conjecture 1.1 (`Papers.arxiv_2306_10283.ramanujanTypePoly_zeros_prime`) hold unconditionally for
all $k \ge 1$ and $n \ge 2$ and are proved in full generality; four intermediate/remark statements
as literally printed in `arXiv:2306.10283v1` (Theorem 2.2 in Section 2, Lemma 2.4 in Section 2,
Proposition 3.3 in Section 3, and the Section 4 reciprocity remark) do not hold unconditionally and
are both explicitly refuted and sharply repaired below, with zero downstream results omitted.

## Source & Attribution

- **Title**: *Zeros of Ramanujan-type Polynomials*
- **Authors**: Bibekananda Maji and Tithi Sarkar (Department of Mathematics, Indian Institute of
  Technology Indore)
- **Copyright**: Copyright © 2023 Bibekananda Maji and Tithi Sarkar, retained under the license
  below.
- **Source**: [https://arxiv.org/abs/2306.10283](https://arxiv.org/abs/2306.10283) — formalized
  from version `arXiv:2306.10283v1` (submitted 17 June 2023; `main.tex`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical summary [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/),
  full legal code [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Consistent with Section 5 of CC BY 4.0, the original work is
  provided as-is and without warranties of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2306_10283/` (and
  `Papers/arxiv_2306_10283/`) together with `README.md` are an AI-generated formalization
  adapted from the preprint above, translating its mathematical definitions, theorems, and proofs
  into machine-checked Lean 4 code. No endorsement by or affiliation with the original authors or
  copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):**
  - `Papers.arxiv_2306_10283.GeneralizedRamanujanRootsConjecture` (`Prop` definition in
    `Papers/arxiv_2306_10283/GeneralizedPoly.lean`, formalizing Conjecture 4.1 in Section 4
    on the non-real roots of $R_{2k+1}^{(\ell)}(Z)$ for $k, \ell \ge 1$).

## Mathematical Scope

Every proved theorem, proposition, lemma, and corollary in `arXiv:2306.10283v1` is formalized
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and
zero imported megatheorems:

- **Theorem 1.2 (Section 1, Main Theorem; `Papers.arxiv_2306_10283.ramanujanTypePoly_zeros`)**:
  For all integers $k \ge 1$ and $n \ge 2$, the Ramanujan-type polynomial
  $$R_{2k+1, n}(z)
    = \sum_{j=1}^k (n^{2j} - 1)(n^{2k+2-2j} - 1)
      \frac{B_{2j} B_{2k+2-2j}}{(2j)! (2k+2-2j)!} (n z)^{2k+2-2j}$$
  has $z = 0$ as its unique real zero (with multiplicity $2$), and all $2k - 2$ non-real complex
  zeros are simple and lie on the circle $|z| = 1 / n$. Standing-hypothesis non-vacuity is
  witnessed by `Papers.arxiv_2306_10283.ramanujanTypePoly_standing_hypotheses_witness`.
- **Chourasiya–Jamal–Maji Prime Conjecture (`Papers.arxiv_2306_10283.ramanujanTypePoly_zeros_prime`)**:
  Unconditionally resolved as an immediate specialization to primes $p$ (`Nat.Prime p`).
- **Lalin–Rogers Polynomial (Section 1, $R_{2k+1, 2}(z)$; `Papers.arxiv_2306_10283.lalinRogersPoly_zeros`)**:
  Unconditional characterization of the real and unit-circle non-real zeros of $R_{2k+1, 2}(z)$
  for all $k \ge 1$.
- **Cited Background Pillars Proved from First Principles**: Lakatos's (2002) criterion for real
  reciprocal polynomials, Schinzel's (2005) criterion for complex self-inversive polynomials, the
  Abramowitz–Stegun two-sided zeta inequalities for $|B_{2n}|$, and Dilcher's (1996) binomial
  convolution identity for Bernoulli polynomials are all proved under standard Lean axioms in
  `PaperLib.Analysis.Polynomial.SelfInversive`,
  `PaperLib.NumberTheory.BernoulliPolynomial.EvenBounds`, and
  `PaperLib.NumberTheory.BernoulliPolynomial.DilcherConvolution`.
- **Open Conjecture in Section 4, Concluding Remarks (Conjecture 4.1)**: The conjecture on the
  simplicity and unit-circle location of non-real roots of the higher-power generalized Ramanujan
  polynomials $R_{2k+1}^{(\ell)}(Z)$ is stated as the `Prop` predicate
  `Papers.arxiv_2306_10283.GeneralizedRamanujanRootsConjecture`, accompanied by an unconditional
  proof for $k = 1$ and all $\ell \ge 1$
  (`Papers.arxiv_2306_10283.generalizedRamanujanPoly_one_roots_real`) and a concrete non-real
  unit-circle root witness at $(k, \ell) = (3, 1)$
  (`Papers.arxiv_2306_10283.generalizedRamanujanPoly_three_one_nonreal_root_witness`).

## Formalization Notes

All notes below refer to the compiled LaTeX source `main.tex` of
Bibekananda Maji and Tithi Sarkar, *Zeros of Ramanujan-type Polynomials*, `arXiv:2306.10283v1`
(submitted 17 June 2023). Importantly, the paper's main result — Theorem 1.2
(`Papers.arxiv_2306_10283.ramanujanTypePoly_zeros`) and its prime specialization resolving
Conjecture 1.1 (`Papers.arxiv_2306_10283.ramanujanTypePoly_zeros_prime`) — holds unconditionally in
its exact stated generality ($k \ge 1$ and $n \ge 2$). Four intermediate/remark statements as
literally printed in `main.tex` admit explicit counterexamples under all standing and local
hypotheses; each is refuted under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
and accompanied by its sharp repaired theorem so that no downstream results are omitted.

1. **Section 2, Theorem 2.2 (Schinzel's criterion, `main.tex:219`, lines 198–205 and 219–230, `arXiv:2306.10283v1`)**:
   - *Source statement*: Lines 198–205 define a reciprocal (or self-inverse) polynomial $p(x)$ of
     degree $n$ by $x^n p(1/x) = p(x)$ (coefficient symmetry $a_j = a_{n-j}$), and Theorem 2.2
     (`main.tex:219`) states Schinzel's unit-circle zero criterion for any reciprocal polynomial
     $p(z) = \sum_{j=0}^k a_j z^j$ of degree $k$ with complex coefficients $a_j \in \mathbb{C}$.
   - *Mathematical divergence*: Over $\mathbb{C}$, Schinzel's 2005 theorem requires $p$ to be
     *self-inversive* ($\overline{a_{k-j}} = \omega a_j$ for some $|\omega| = 1$) rather than
     complex reciprocal without conjugation ($a_{k-j} = a_j$). Over $\mathbb{R}$ (as for $H(z)$ in
     Section 3), the two notions coincide ($\omega = 1$). Over $\mathbb{C}$,
     $p(z) = z^2 + (1 + \mathrm{i}/2) z + 1 \in \mathbb{C}[z]$ satisfies $p \ne 0$, $\deg p = 2$,
     $a_j = a_{2-j}$, and strict Schinzel dominance $\frac{1}{2} < 1 = |a_2|$ at $(c, d) = (1, 1)$,
     while every root satisfies $|z| \ne 1$.
   - *Lean formalization*: `Papers.arxiv_2306_10283.erratum_thm2_2_complex_reciprocal_counterexample`
     and `Papers.arxiv_2306_10283.erratum_thm2_2_refuted` establish the counterexample and refute
     the un-conjugated complex-reciprocal statement (`Polynomial.IsSelfReciprocal`) under standard
     Lean axioms; `Papers.arxiv_2306_10283.schinzel_selfInversive_unit_circle_roots` and
     `Papers.arxiv_2306_10283.schinzel_selfInversive_unit_circle_simple_roots` prove the sharp
     criteria for self-inversive complex polynomials (`Polynomial.IsSelfInversive`). No downstream
     results are omitted (Section 3 applies Schinzel's criterion solely to real self-reciprocal
     polynomials, which are automatically self-inversive).

2. **Section 2, Lemma 2.4 (Dilcher's convolution identity, `main.tex:241`, lines 241–246, `arXiv:2306.10283v1`)**:
   - *Source statement*: For $m \in \mathbb{N}$ ($m \ge 1$), Lemma 2.4 (`main.tex:241`) prints
     $$\sum_{j=0}^m \binom{m}{j} B_j(a) B_{m-j}(b)
       = m(a + b + 1) B_{m-1}(a + b) - (m - 1) B_m(a + b).$$
   - *Mathematical divergence*: The factor $(a + b + 1)$ on the right-hand side has a sign difference
     from Dilcher's convolution identity $(a + b - 1)$. At $(m, a, b) = (1, 0, 0)$ the left-hand side
     is $-1$ whereas the $(a + b + 1)$ expression is $+1$, and at $(m, a, b) = (2, 0, 0)$ it gives
     $-7/6$ instead of $5/6$. In Section 3 (eq. (3.21) in the proof of Proposition 3.3), Lemma 2.4
     is evaluated only at even $m = 2k + 2 \ge 4$ and $a + b \in \{0, 1/2, 1\}$ where
     $B_{2k+1}(a + b) = 0$, so eq. (3.21) is unaffected.
   - *Lean formalization*: `Papers.arxiv_2306_10283.erratum_lemma2_4_sign_counterexample` and
     `Papers.arxiv_2306_10283.erratum_lemma2_4_refuted` establish the counterexamples and refute
     the printed $(a + b + 1)$ formula under standard Lean axioms;
     `Papers.arxiv_2306_10283.dilcher_bernoulli_convolution_repaired` and
     `Papers.arxiv_2306_10283.aeval_dilcher_bernoulli_convolution_repaired` prove the sharp
     identity with $(a + b - 1)$ over $\mathbb{R}$ and arbitrary commutative $\mathbb{Q}$-algebras.
     No downstream results are omitted.

3. **Section 3, Proposition 3.3 (Schinzel dominance for Ramanujan-type polynomials, `main.tex:313`, lines 313–319 and 341–447, `arXiv:2306.10283v1`)**:
   - *Source statement*: For $k \ge 1$ and $n \ge 2$, Proposition 3.3 (`main.tex:313`) states
     $$|A_{k-1}| \ge \inf_{\substack{c, d \in \mathbb{C} \\ |d| = 1}} \sum_{j=0}^{k-1} |c A_j - d A_{k-1}|$$
     (and eq. (3.9) in the proof writes $\sum_{j=0}^{k-1} |c A_j - d^{k-1-j} A_{k-1}|$).
   - *Mathematical divergence*: Both complex infima equal $\min_{t \ge 0} \sum_{j=0}^{k-1} \bigl|t |A_j| - |A_{k-1}|\bigr|$ (`Papers.arxiv_2306_10283.prop33ConstInf_eq_prop33SchinzelInf`). Rewriting $|c A_j - A_{k-1}| = c |A_j| - |A_{k-1}|$ requires $c \ge \max_{0 \le j < k} (|A_{k-1}| / |A_j|)$, which is not satisfied by $0 < c < c_{n, k}$ when $k \ge 5$ and $n$ is large (as $n \to \infty$, the interior ratios $|A_j| / |A_{k-1}|$ approach $\zeta(2j+2)\zeta(2k-2j) / (\zeta(2)\zeta(2k)) \approx 6/\pi^2 \approx 0.6079$, and for instance at $k = 5, n = 7$ or $n = 10$, both infima strictly exceed $|A_4|$).
   - *Lean formalization*: `Papers.arxiv_2306_10283.erratum_prop3_3_counterexample_prime` ($k = 5, n = 7$), `Papers.arxiv_2306_10283.erratum_prop3_3_counterexample_ten` ($k = 5, n = 10$), and `Papers.arxiv_2306_10283.prop33_refuted` refute the universal inequality under standard Lean axioms; `Papers.arxiv_2306_10283.prop33_strict_of_n_eq_two` ($n = 2$, all $k \ge 1$) and `Papers.arxiv_2306_10283.prop33_strict_of_k_le_four` ($1 \le k \le 4$, all $n \ge 2$) prove the exact positive Schinzel regimes; and `Papers.arxiv_2306_10283.reducedRamanujanTypePoly_roots_nonreal_unit_circle_simple` proves unconditionally for all $k \ge 1$ and $n \ge 2$ that all roots of $H(z)$ are non-real, simple, and unimodular via strict log-convexity of sieved even zeta values $(1 - n^{-2r})\zeta(2r)$ and a trigonometric total-variation criterion, keeping Theorem 1.2 (Section 1, Main Theorem) and Conjecture 1.1 intact in full generality. No downstream results are omitted.

4. **Section 4, Concluding Remarks (`main.tex:505`, lines 501–505, `arXiv:2306.10283v1`)**:
   - *Source statement*: For $k, \ell \ge 1$, `main.tex:505` (lines 501–505) states that
     $R_{2k+1}^{(\ell)}(Z) := \sum_{j=0}^{k+1} (-1)^{(\ell+1)j} \frac{B_{2j}^\ell}{(2j)!^\ell} \frac{B_{2k+2-2j}^\ell}{(2k+2-2j)!^\ell} Z^j$
     is a reciprocal polynomial ($Z^{k+1} p(1/Z) = p(Z)$).
   - *Mathematical divergence*: Index reflection $j \mapsto k + 1 - j$ yields $Z^{k+1} R_{2k+1}^{(\ell)}(1/Z) = (-1)^{(\ell+1)(k+1)} R_{2k+1}^{(\ell)}(Z)$, so $R_{2k+1}^{(\ell)}(Z)$ is self-reciprocal if and only if $(\ell + 1)(k + 1)$ is even ($\ell$ odd or $k$ odd), and skew-reciprocal ($p_{\mathrm{rev}} = -p$) when both $k$ and $\ell$ are even (e.g., $(k, \ell) = (2, 2)$), while remaining complex self-inversive (`Polynomial.IsSelfInversive`) with phase $\omega = (-1)^{(\ell+1)(k+1)}$ for all $k, \ell \in \mathbb{N}$.
   - *Lean formalization*: `Papers.arxiv_2306_10283.erratum_sec4_generalizedRamanujanPoly_not_reciprocal` and `Papers.arxiv_2306_10283.generalizedRamanujanPoly_not_always_selfReciprocal` witness the $(k, \ell) = (2, 2)$ failure of self-reciprocity; `Papers.arxiv_2306_10283.reverse_generalizedRamanujanPoly`, `Papers.arxiv_2306_10283.isSelfReciprocal_generalizedRamanujanPoly_iff`, and `Papers.arxiv_2306_10283.isSelfInversive_map_generalizedRamanujanPoly` prove the exact signed reversal law, parity characterization, and complex self-inversiveness for all $k, \ell \in \mathbb{N}$. No downstream results are omitted.

## Module Structure

| Module | Paper Sections | Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2306_10283/Defs.lean` | Sections 1–2 | Classical Ramanujan polynomials $R_{2k+1}(z)$, Lalin–Rogers polynomials $R_{2k+1, 2}(z)$, Ramanujan-type polynomials $R_{2k+1, n}(z)$, reduced polynomials $H(z)$ and $\widetilde{H}(w)$, Lakatos's and Schinzel's unit-circle criteria, Bernoulli bounds, and Dilcher's convolution identity |
| `Papers/arxiv_2306_10283/AuxiliaryLemmas.lean` | Section 3 | Extremal analysis of $f_n(x)$ and $g_n(x)$ (Lemmas 3.1–3.2), Bernoulli sum bounds, Proposition 3.3 counterexamples and positive regimes ($n = 2$ and $k \le 4$), sieved-zeta strict U-shaped monotonicity of $|A_j|$, and unconditional unit-circle simplicity of $H(z)$ |
| `Papers/arxiv_2306_10283/MainTheorem.lean` | Sections 1 & 3 | Main theorem (`ramanujanTypePoly_zeros`), exact non-real root count $2k - 2$, resolution of the Chourasiya–Jamal–Maji prime conjecture (`ramanujanTypePoly_zeros_prime`), Lalin–Rogers $n = 2$ corollary, and explicit benchmark witnesses at $(k, n) = (2, 3)$ and $(5, 7)$ |
| `Papers/arxiv_2306_10283/GeneralizedPoly.lean` | Section 4 | Dixit–Gupta and Banerjee–Sahani sums, higher-power generalized Ramanujan polynomials $R_{2k+1}^{(\ell)}(z)$ and $R_{2k+1}^{(\ell)}(Z)$, $\ell = 1$ bridge, signed reversal law and self-inversiveness, `GeneralizedRamanujanRootsConjecture`, and unconditional $k = 1$ proof |
| `Papers/arxiv_2306_10283/` | All | Top-level paper umbrella re-exporting all submodules |
