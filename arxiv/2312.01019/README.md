# A Note on Finite Number Rings (`arXiv:2312.01019v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *A Note on Finite Number Rings* by Suk-Geun Hwang, Woo Jeon, Ki-Bong Nam,
and Tung T. Nguyen (`arXiv:2312.01019v1`).

## Formalization Notes

The notes below record boundary-case statement discrepancies identified while formalizing the
compiled LaTeX source of Suk-Geun Hwang, Woo Jeon, Ki-Bong Nam, and Tung T. Nguyen, *A Note on
Finite Number Rings* (`arXiv:2312.01019v1`, `main.tex`).

Throughout the paper (Abstract, line 84; Section 1, line 116), the radical degree $m$ and modulus
$n$ are assumed to be positive integers ($m \ge 1$, $n \ge 1$), and $p$ is a prime number. Note
that `\newtheorem{cor}[thm]{Corollary}` (`main.tex`, line 97) shares the theorem counter across
Sections 2 and 3. Under the paper's standing assumptions, the three corollaries below omit the
boundary hypothesis $m \ge 2$ excluding the linear case $m = 1$.

---

### 1. Subsection 2.2, Corollary 5 (`main.tex`, lines 358–360)

- **Compiled source statement (`arXiv:2312.01019v1`, lines 358–360)**:
  > If the $m$-power map $f^{[m]}$ is onto then $x^m - r$ is reducible.
- **Note**:
  Proposition 4 (`\label{quad55}`, lines 351–357) shows that $r$ lies in the image of
  $f^{[m]} : \mathbb{Z}_p \to \mathbb{Z}_p$ if and only if $x^m - r$ has a linear factor in
  $\mathbb{Z}_p[x]$. Having a linear factor implies that $x^m - r$ is reducible when $m \ge 2$,
  because the linear factor then has strictly smaller positive degree than $x^m - r$. When $m = 1$,
  however, $f^{[1]}$ is the identity map on $\mathbb{Z}_p$ (hence surjective), while
  $x^1 - r = x - r \in \mathbb{Z}_p[x]$ has degree $1$ and is irreducible over the field
  $\mathbb{Z}_p$.
- **Lean counterexample (`Papers/arxiv_2312_01019/UnitalDet.lean`)**:
  `Papers.arxiv_2312_01019.counterexample_surjective_powMap_m_eq_one` verifies for $p = 3$,
  $m = 1$, and $r = 1 \in \mathbb{Z}_3$ that $p$ is prime, $0 < m$, `powMap (ZMod 3) 1` is
  surjective, and `Irreducible (Polynomial.X ^ 1 - Polynomial.C (1 : ZMod 3))` holds.
- **Amended statement (`Papers/arxiv_2312_01019/UnitalDet.lean`)**:
  `Papers.arxiv_2312_01019.not_irreducible_X_pow_sub_C_of_surjective_powMap` proves that for
  every prime $p$, integer $m \ge 2$, and $r \in \mathbb{Z}_p$, surjectivity of
  `powMap (ZMod p) m` implies `¬ Irreducible (Polynomial.X ^ m - Polynomial.C r)`.

---

### 2. Subsection 2.2, Corollary 6 (`\label{cor:m_less_than_3}`, `main.tex`, lines 362–367)

- **Compiled source statement (`arXiv:2312.01019v1`, lines 362–364)**:
  > Suppose that $m \le 3$. Then $x^m - r$ is reducible if and only if $r$ belongs to the image of
  > the $m$-power map.
- **Note**:
  For $m \in \{2, 3\}$, a polynomial of degree $m$ over $\mathbb{Z}_p$ is reducible if and only if
  it admits a linear factor, which by Proposition 4 holds if and only if $r$ lies in the image of
  $f^{[m]}$. At the positive integer $m = 1 \le 3$, every $r \in \mathbb{Z}_p$ belongs to the image
  of $f^{[1]}$, whereas $x^1 - r = x - r$ is irreducible in $\mathbb{Z}_p[x]$.
- **Lean counterexample (`Papers/arxiv_2312_01019/UnitalDet.lean`)**:
  `Papers.arxiv_2312_01019.counterexample_m_le_three_m_eq_one` verifies for $p = 3$, $m = 1$,
  and $r = 1 \in \mathbb{Z}_3$ that $p$ is prime, $0 < 1$, $1 \le 3$,
  `1 ∈ Set.range (powMap (ZMod 3) 1)`, and
  `Irreducible (Polynomial.X ^ 1 - Polynomial.C (1 : ZMod 3))`.
- **Amended statement (`Papers/arxiv_2312_01019/UnitalDet.lean`)**:
  `Papers.arxiv_2312_01019.not_irreducible_X_pow_sub_C_iff_mem_range_powMap` proves the
  equivalence for all primes $p$, $2 \le m \le 3$, and $r \in \mathbb{Z}_p$.

---

### 3. Section 3, Corollary 12 (`\label{cor:counting}`, `main.tex`, lines 662–677)

- **Compiled source statement (`arXiv:2312.01019v1`, lines 662–670)**:
  > Suppose that $\mathbb{F}_q$ contains a primitive $m$-root of unity. Let $M$ be the positive
  > integer such that (1) $m \mid M$ and $\mathrm{rad}(M) = \mathrm{rad}(m)$, and
  > (2) $\gcd(M, \frac{q - 1}{M}) = 1$. Then, the number of $r \in \mathbb{F}_q$ such that
  > $x^m - r$ is irreducible is $\varphi(M) \frac{q - 1}{M}$.
- **Note**:
  The proof on lines 672–677 parametrizes $r$ via its multiplicative order $\mathrm{ord}(r)$ in the
  cyclic unit group $\mathbb{F}_q^\times$, which counts nonzero radicands $r \in \mathbb{F}_q^\times$.
  When $m \ge 2$, $x^m - 0 = x^m$ is reducible, so restricting to $\mathbb{F}_q^\times$ does not
  change the count over $\mathbb{F}_q$. When $m = 1$, however, $\mathbb{F}_q$ contains the
  primitive $1$-st root of unity $1$, the unique $M \mid q - 1$ with $1 \mid M$,
  $\mathrm{rad}(M) = \mathrm{rad}(1) = 1$, and $\gcd(M, \frac{q - 1}{M}) = 1$ is $M = 1$, and
  $x^1 - r = x - r$ is irreducible in $\mathbb{F}_q[x]$ for all $q$ elements $r \in \mathbb{F}_q$
  (including $r = 0$), whereas $\varphi(1) \frac{q - 1}{1} = q - 1$.
- **Lean counterexample (`Papers/arxiv_2312_01019/FiniteFieldExt.lean`)**:
  `Papers.arxiv_2312_01019.counterexample_counting_m_eq_one` verifies for
  $\mathbb{F}_3 = \mathrm{ZMod}\ 3$, $m = 1$, and $M = 1$ that all hypotheses hold while
  `Nat.card {r : ZMod 3 // Irreducible (Polynomial.X ^ 1 - Polynomial.C r)} = 3` and
  `Nat.totient 1 * ((Nat.card (ZMod 3) - 1) / 1) = 2`.
- **Amended statements (`Papers/arxiv_2312_01019/FiniteFieldExt.lean`)**:
  - `Papers.arxiv_2312_01019.natCard_irreducible_X_pow_sub_C` proves the formula
    $\varphi(M) \frac{q - 1}{M}$ over all $r \in \mathbb{F}_q$ for every $m \ge 2$.
  - `Papers.arxiv_2312_01019.natCard_units_irreducible_X_pow_sub_C` proves the formula
    $\varphi(M) \frac{q - 1}{M}$ over nonzero radicands $u \in \mathbb{F}_q^\times$ for all
    $m \ge 1$.

## Source & Attribution

- **Title**: *A Note on Finite Number Rings*
- **Authors**: Suk-Geun Hwang, Woo Jeon, Ki-Bong Nam, and Tung T. Nguyen
- **Copyright**: Copyright © 2023 Suk-Geun Hwang, Woo Jeon, Ki-Bong Nam, and Tung T. Nguyen
  (retained under the source license)
- **Source**: https://arxiv.org/abs/2312.01019 (`arXiv:2312.01019v1`, submitted 2023-12-01)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  https://creativecommons.org/licenses/by/4.0/ (legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original preprint is licensed without warranties of any kind,
  as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2312_01019/` and
  `Papers/arxiv_2312_01019/*.lean`) and accompanying documentation (`README.md`) are
  an AI-generated formalization adapted from the source preprint `arXiv:2312.01019v1`, translating
  its mathematical definitions, statements, and proofs into Lean 4. No endorsement by, or
  affiliation with, the original authors or copyright holders is implied.

## Mathematical Scope

All compiled definitions, lemmas, propositions, theorems, corollaries, remarks, and examples in
`arXiv:2312.01019v1` are formalized under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with no custom axioms, megatheorems, or conditional conjecture hypotheses.

Boundary notes for the degree-one case $m = 1$ in three corollaries are documented in
`## Formalization Notes` together with compiling counterexamples and amended statements.

## Section-to-Module Mapping

All Lean declarations reside in `namespace Papers.arxiv_2312_01019`.

| Paper section (`arXiv:2312.01019v1`) | Lean module | Main formalized contents |
|:--- |:--- |:--- |
| Section 1: Introduction (lines 104–136) | `Papers/arxiv_2312_01019/Defs.lean` | Coordinate-tuple carrier `RadicalExtension R m r` (`FiniteNumberRing n m r`, `GaussianZMod n`), basis multiplication law Eq. (1), canonical quotient isomorphisms `algEquivQuotient` and `ringEquivQuotient`, power map `powMap`, and squarefree radical `natRadical` |
| Section 2 & Subsection 2.3: Ring-theoretic properties and Gaussian integers over $\mathbb{Z}_p$ (lines 188–238, 444–463) | `Papers/arxiv_2312_01019/DomainField.lean` | Equivalence of finite commutative domains and fields (`isDomain_iff_isField_of_finite`), Chinese Remainder prime-power decomposition (`FiniteNumberRing.ringEquivPiPrimeFactors`), primality and irreducibility field criterion (`FiniteNumberRing.isField_iff_prime_and_irreducible`), Pythagorean primes (`IsPythagoreanPrime`), and field criterion for $\mathbb{Z}_p[i]$ (`GaussianZMod.isField_iff_not_isPythagoreanPrime`) |
| Subsections 2.1 & 2.2: Units in $\mathbb{Z}_n[\sqrt[m]{r}]$ and $m$-power map (lines 239–403) | `Papers/arxiv_2312_01019/UnitalDet.lean` | Unital matrix algebra embedding (`RadicalExtension.unitalMatrixAlgHom`), unital determinant unit and field criteria (`FiniteNumberRing.isUnit_iff_isUnit_unitalDet`, `FiniteNumberRing.isField_of_forall_ne_zero_unitalDet_ne_zero`), circulant specialization at $r = 1$, quadratic and cubic unital determinants, and $m$-power map irreducibility and surjectivity criteria over `ZMod p` |
| Section 3: Finite rings over finite fields (lines 600–680) | `Papers/arxiv_2312_01019/FiniteFieldExt.lean` | Cyclic Galois group generated by Frobenius (`galoisGroup_generated_by_frobeniusAut`), multiplicative order modulo $b$ (`natOrdMod`, `intOrdMod`), equal-degree factorization of $x^m - r$ (`equal_degree_factorization_X_pow_sub_C`), algebra isomorphism $\mathbb{F}_q[\sqrt[m]{r}] \cong \mathbb{F}_{q^t}^{m/t}$ (`RadicalExtension.nonempty_algEquiv_pi_of_finrank`), divisor-power irreducibility characterization, exact enumeration of irreducible binomials (`natCard_irreducible_X_pow_sub_C`), and squarefree reducibility when primitive $m$-th roots of unity are absent |
| Paper umbrella | `Papers/arxiv_2312_01019/` | Re-exports all modules of the formalization |
