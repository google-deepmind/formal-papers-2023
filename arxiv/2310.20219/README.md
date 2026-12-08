# Formalization of *An Esoteric Identity with Many Parameters and Other Elliptic Extensions of Elementary Identities* (`arXiv:2310.20219v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Machine-checked Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) of Gaurav Bhatnagar, Archna Kumari, and Michael J. Schlosser, *"An esoteric identity
with many parameters and other elliptic extensions of elementary identities"* (`arXiv:2310.20219v1`).

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Gaurav Bhatnagar,
Archna Kumari, and Michael J. Schlosser, *"An esoteric identity with many parameters and other
elliptic extensions of elementary identities"* (`arXiv:2310.20219v1`,
`main.tex`) in Lean 4 under standard Lean axioms.

### 1. Final Numerator Factor in the $q \mapsto q^2$, $a \to q^{-1}$ Specialization of Eq. (2.14)

- **Source location**: `main.tex` (`arXiv:2310.20219v1`), Section 2
  (*"Elementary Examples"*), subsection *"Some special cases of Eq. (2.13)"*,
  lines 814–817.
- **Printed statement**:
  $$\sum_{k=1}^{n} q^{6n-6k}[2k-1]_{q}[2k]_{q}[2k+1]_{q}[2k+2]_{q}[4k+1]_{q}
  = \frac{[2n-1]_{q}[2n]_{q}[2n+1]_{q}[2n+2]_{q}[2n+3]_{q}[2n+5]_{q}}{[6]_{q}}.$$
- **Note**: The final $q$-integer factor in the numerator on the right-hand side is
  printed as $[2n+5]_q$, whereas the exact specialization of Eq. (2.14) (`main.tex`
  lines 779–782) under $q \mapsto q^2$ and $a \to q^{-1}$ yields $[2n+4]_q$. Specifically, substituting
  $q \mapsto q^2$ and $a \to q^{-1}$ into $[m]_{a;q^2} = \frac{1-q^{2m}}{1-q^2}\frac{1-q^{2m-1}}{1-q}$
  gives $[k]_{q^{-1};q^2} = [2k-1]_q$, $[k+1]_{q^{-1};q^2} = [2k+1]_q$, and
  $[3]_{q^{4k-5};q^2} = [4k+1]_q [6]_q / ([2k]_q [2k+2]_q)$ (after clearing denominators), while
  the right-hand side $[n]_{q^{-1};q^2}[n+1]_{q^{-1};q^2}[n+2]_{q^{-1};q^2}$ evaluates to
  $$\frac{[2n-1]_q [2n]_q [2n+1]_q [2n+2]_q [2n+3]_q [2n+4]_q}{[6]_q}.$$
  The printed $[2n+5]_q$ appears to be a typographical carryover from the immediately preceding
  $q \mapsto q^2$, $a \to q$ specialization (`main.tex` lines 809–812), whose numerator is
  $[2n]_q [2n+1]_q [2n+2]_q [2n+3]_q [2n+4]_q [2n+5]_q$.
- **Lean counterexample on genuine carriers**:
  `Papers.arxiv_2310_20219.not_m3rising2_q2_qinv_printed` in
  `Papers/arxiv_2310_20219/ElementarySpecializations.lean` proves under standard Lean axioms the
  negation of the printed identity over $\mathbb{C}$ under all standing hypotheses ($q \ne 0$,
  $q \ne 1$, $[6]_q \ne 0$) by evaluating at $n = 1$ and $q = 2 \in \mathbb{C}$ (where
  $[6]_2 = 63 \ne 0$):
  - Left-hand side: $[1]_2 [2]_2 [3]_2 [4]_2 [5]_2 = 1 \cdot 3 \cdot 7 \cdot 15 \cdot 31 = 9765$.
  - Printed right-hand side:
    $[1]_2 [2]_2 [3]_2 [4]_2 [5]_2 [7]_2 / [6]_2 = 9765 \cdot 127 / 63 = 19685 \ne 9765$.
- **Formalized statement**:
  `Papers.arxiv_2310_20219.m3rising2_q2_qinv` in
  `Papers/arxiv_2310_20219/ElementarySpecializations.lean` proves under standard Lean axioms the
  corrected identity with $[2n+4]_q$ in place of $[2n+5]_q$ over an arbitrary field $K$ for all
  $n \in \mathbb{N}$ and all $q \in K$ satisfying $[6]_q \ne 0$, accompanied by the concrete
  rational witness in `Papers.arxiv_2310_20219.q_specializations_witness`.

## Source & Attribution

- **Title**: *An esoteric identity with many parameters and other elliptic extensions of elementary identities*
- **Author(s)**: Gaurav Bhatnagar, Archna Kumari, and Michael J. Schlosser
- **Copyright**: Copyright © 2023 Gaurav Bhatnagar, Archna Kumari, and Michael J. Schlosser (retained under CC BY 4.0).
- **Source**: [https://arxiv.org/abs/2310.20219](https://arxiv.org/abs/2310.20219) (`arXiv:2310.20219`, `arXiv:2310.20219v1`, submitted October 31, 2023; `math.NT`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2310_20219/` and `Papers/arxiv_2310_20219/*.lean`) and accompanying documentation (`README.md`) are an AI-generated Lean 4 formalization adapted from `arXiv:2310.20219v1`, translating the mathematical definitions, lemmas, propositions, and theorems into formal Lean 4 proofs. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Complete formalization of all compiled sections (Sections 1–4) of `main.tex` (`arXiv:2310.20219v1`)
  inside `namespace Papers.arxiv_2310_20219`, proved under standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.
- **Reusable elliptic hypergeometric foundations**:
  - `PaperLib.Analysis.EllipticHypergeometric.Basic`: modified Jacobi theta functions
    $\theta(x; p)$ built on `TauCeti.qTheta`, Weierstrass's three-term theta addition identity (in
    4-variable multiplicative and 5-variable rational forms), theta-shifted factorials
    $(a; q, p)_k$, and Euler's finite-product telescoping lemma over arbitrary fields.
  - `PaperLib.Analysis.EllipticHypergeometric.EllipticFunctionFactorization`: Rosengren's
    theta-product factorization theorem characterizing doubly periodic meromorphic functions on
    $\mathbb{C}$ (proved from first principles via Liouville's theorem on compact fundamental
    parallelograms).
  - `PaperLib.Analysis.EllipticHypergeometric.EllipticNumber`: Schlosser--Yoo elliptic numbers
    $[z]_{a,b;q,p}$ and elliptic weights $W_{a,b;q,p}(k)$, elliptic factorials $[n]_{a,b;q,p}!$,
    cocycle and quadratic difference relations, $p = 0$ specializations ($[z]_{a,b;q}$, $[z]_{a;q}$,
    $[z]_{(b;q)}$ and their weights), and `Filter.Tendsto` degenerations to classical $q$-numbers.
- **Statement discrepancy note**: In Section 2 (`main.tex` lines 814–817), the printed
  $q \mapsto q^2$, $a \to q^{-1}$ specialization of Eq. (2.14) writes $[2n+5]_q$ in place
  of $[2n+4]_q$ as its final numerator factor. Both a disproof
  (`Papers.arxiv_2310_20219.not_m3rising2_q2_qinv_printed`) and the amended identity
  (`Papers.arxiv_2310_20219.m3rising2_q2_qinv`) are formalized under standard Lean axioms; see
  `## Formalization Notes`.

## Module Architecture & Section Correspondence

| Module | Source Coverage (`main.tex`, `arXiv:2310.20219v1`) | Key Formalized Results (`Papers.arxiv_2310_20219`) |
|:--- |:--- |:--- |
| [`Papers/arxiv_2310_20219/`](Papers/arxiv_2310_20219/) | Paper root export | Re-exports all five paper modules |
| [`ElementaryTelescoping.lean`](Papers/arxiv_2310_20219/ElementaryTelescoping.lean) | Section 2: Eqs. (2.1a)–(2.1c), Eq. (2.2) (Theorem 4), Remark on Eq. (1.9b), Eq. (2.6) (Theorem 5), Eq. (2.7), Eq. (2.8), Eq. (2.13), Eq. (2.15) (Theorem 6) | `elliptic_odd_telescoping`, `elliptic_rising_factorial_sum`, `elliptic_even_sum`, `elliptic_m3_rising_sum`, `elliptic_inv_rising_factorial_sum`, `aqNumber_one`, `aqNumber_self`, `bqNumber_one`, `bqNumber_self` |
| [`ElementarySpecializations.lean`](Papers/arxiv_2310_20219/ElementarySpecializations.lean) | Section 2: special cases of Eq. (2.2) (Eqs. (2.3)–(2.5), the $a \to \infty$ and $a \to 0$ $q$-analogues, $a,b \to 1, q$), Eq. (2.7) (Eqs. (2.9)–(2.11), triangular & $1,q$ cases), and Eq. (2.13) (Eq. (2.14), $a \to 0, 1, q$, $q \mapsto q^2$ with $a \to q, q^{-1}$) | `abq_odd_telescoping`, `aq_odd_telescoping`, `bq_odd_telescoping`, `q_odd_telescoping_right`, `q_odd_telescoping_left`, `abq_even_sum`, `q_triangular_sum_right`, `q_triangular_sum_left`, `aq_m3_rising_sum`, `not_m3rising2_q2_qinv_printed`, `m3rising2_q2_qinv` |
| [`IndefiniteSums.lean`](Papers/arxiv_2310_20219/IndefiniteSums.lean) | Section 3: Eqs. (3.1)–(3.2), Frenkel--Turaev $e = a q^{n+1}$ sum, elliptic Warnaar $q$-cubes (cf. Eq. (2.12)), Remark 1 Eq. (3.3) & cubic basic extension, Remark 2 Gasper--Schlosser multibasic Eq. (3.4) | `multibasic_indefinite_elliptic_sum`, `frenkelTuraev_indefinite_sum`, `elliptic_indefinite_sum`, `q_indefinite_sum`, `elliptic_warnaar_cubes`, `warnaar_q_cubes`, `q_sum_odd_numbers`, `cubic_q_sum_odd_numbers` |
| [`EsotericIdentity.lean`](Papers/arxiv_2310_20219/EsotericIdentity.lean) | Section 1: Eq. (1.1), $\lim_{q \to 1} [z]_q = z$, Eq. (1.3), double periodicity & meromorphy (Proposition 2), Theorem 1 (Eq. (1.4)), and Section 4 proof (Eq. (4.1)) | `q_geometric_sum`, `q_number_limit_one`, `elliptic_geometric_sum`, `ellipticNumber_elliptic_periods`, `ellipticNumber_exists_thetaRatio`, `ellipticWeight_exists_thetaRatio`, `esoteric_telescope_step`, `esoteric_elliptic_identity` |
| [`EsotericSpecializations.lean`](Papers/arxiv_2310_20219/EsotericSpecializations.lean) | Section 1 & Section 4: hypergeometric ($q = 1$) identity, sum of cubes, Eqs. (4.2)–(4.3), Eqs. (1.5a)–(1.5b) | `esoteric_polynomial_identity`, `esoteric_rational_identity`, `sum_cubes_formula`, `esoteric_aq_identity`, `esoteric_q_identity`, `q_sum_integers_double_index`, `q_sum_cubes_esoteric` |

## Non-Vacuity & Intended-Domain Witnesses

Every major elliptic, $a,b;q$-, $a;q$-, and $q$-identity is accompanied by a concrete joint
intended-domain witness theorem proving simultaneously under standard Lean axioms that all
denominator/nonvanishing hypotheses and the identity itself hold at explicit non-degenerate complex
or rational parameters (for example, nonzero nome $p = 1/10$ with $\lVert p \rVert < 1$, $q = 1/3$,
$a = 1/5$, $b = 1/7$, and $n = 2$ in `esoteric_elliptic_identity_witness`,
`elliptic_odd_telescoping_witness`, `multibasic_indefinite_elliptic_sum_witness`,
`elliptic_indefinite_sum_witness`, and `elliptic_warnaar_cubes_witness`).
