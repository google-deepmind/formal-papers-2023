# Dynamics of the Fibonacci Order of Appearance Map

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the paper *"Dynamics of the Fibonacci Order of Appearance Map"* by
Molly FitzGibbons, Steven J. Miller, and Amanda Verga (`arXiv:2309.14501`).

## Formalization Notes

All citations refer to the compiled LaTeX source `main.tex`
(`arXiv:2309.14501`). Each item below is accompanied by a compiling counterexample and a repaired
theorem in [`Errata.lean`](Papers/arxiv_2309_14501/Errata.lean) on the canonical Fibonacci order of appearance `fibOrder`.

1. **Lemma 3.1 (Section 3, lines 291–295): positive-exponent requirement at $a = 0$**
   - **Source statement**: Writes $z^i(5^a \cdot n) = c_{(i, a, n)} 5^{a_i}$ with
     $\gcd(c_{(i, a, n)}, 5) = 1$ and $a_i \in \mathbb{Z}^+$ (`a_i ≥ 1`) for $i, n \in \mathbb{Z}_{\ge 0}$
     and $a \in \mathbb{Z}_{\ge 0}$ (under the standing positive-integer domain $n \ge 1$).
   - **Note**: When $a = 0$ and $5 \nmid z^i(n)$, the power of $5$ dividing $z^i(5^0 \cdot n)$
     is $5^0$, so $a_i = 0 \notin \mathbb{Z}^+$. For example, at $n = 2 \ge 1$, $a = 0$, and $i = 1$,
     $z^1(5^0 \cdot 2) = z(2) = 3$ (and at $i = 0$, $z^0(5^0 \cdot 2) = 2$), neither of which can
     be factored as $c \cdot 5^{a_i}$ with $a_i \ge 1$. Note that lines 320 and 336 of the source
     proof itself relax this condition to $a_i \in \mathbb{Z}_{\ge 0}$.
   - **Lean verification**: `erratum_lemma3_1_counterexample` proves the impossibility of $a_i \ge 1$
     at $n = 2, a = 0$ for both $i = 1$ and $i = 0$. `fibOrder_iterate_five_pow_mul_decomp` and
     `erratum_lemma3_1_repaired` establish the repaired decomposition over `a_i : ℕ` (`a_i ≥ 0`),
     together with `fibOrder_iterate_five_pow_mul_pos_exp` showing that $1 \le a_i$ holds whenever
     $1 \le a$.

2. **Lemma 3.2 (Section 3, line 349) and Proof of Theorem 1.3 (line 390): boundary at $k = 0$**
   - **Source statement**: Lemma 3.2 states that for all $k, m \in \mathbb{Z}$ with $k \ge 0$,
     $m \ge 4$, and $2k + 2 \le m$, $z^k(10^m) = 3 \cdot 5^m \cdot 2^{m - 2k}$. The proof of
     Theorem 1.3 (line 390) invokes this formula at $k - 1$ to claim
     $z^{k-1}(10^{2k+2}) = 12 \cdot 5^{2k+2} \cdot 2^2$ for every positive integer $k$.
   - **Note**: At $k = 0$ and $m = 4$ (satisfying $k \ge 0$, $m \ge 4$, and $2k + 2 = 2 \le 4$),
     $z^0(10^4) = 10^4 = 10000 \ne 30000 = 3 \cdot 5^4 \cdot 2^{4 - 0}$. Correspondingly, line 390
     is false at $k = 1$, where $z^0(10^4) = 10000 \ne 12 \cdot 5^4 \cdot 2^2 = 30000$, although
     Theorem 1.3 itself remains valid at $k = 1$ because $10^4$ is not a fixed point.
   - **Lean verification**: `erratum_lemma3_2_counterexample` and
     `erratum_thm1_3_proof_k_one_counterexample` refute the $k = 0$ and $k - 1 = 0$ identities.
     `fibOrder_iterate_ten_pow` and `erratum_lemma3_2_repaired` prove Lemma 3.2 for `1 ≤ k`, and
     `fixedPointOrder_ten_pow` proves Theorem 1.3 by splitting `k = 1` from `2 ≤ k`.

3. **Lemma 4.1 (Section 4, lines 416 and 447): negative exponents when $a < 2k$**
   - **Source statement**: States that for all $k, a \in \mathbb{Z}$ with $2 \le k$ and $4 \le a$,
     $z^k(2^a) = \mathrm{lcm}(2^{a - 2k} \cdot 3, 4)$; the inductive proof at line 447 likewise
     evaluates $\mathrm{lcm}(2^{a - 2(k + 1)} \cdot 3, 4)$ in the branch $a \le 2k + 2$.
   - **Note**: When $a < 2k$ (for instance $k = 3, a = 4$, or $k = 2, a = 4$ in line 447),
     $2^{a - 2k} \cdot 3 = 3/4 \notin \mathbb{Z}$, so the integer least common multiple is not
     defined on integer arguments (while the true value stabilizes at $z^k(2^a) = 12$).
   - **Lean verification**: `erratum_lemma4_1_counterexample` and
     `erratum_lemma4_1_proof_branch_counterexample` show in $\mathbb{Q}$ that the exponentiated
     term equals $3/4 \notin \mathbb{Z}$ at $(k, a) = (3, 4)$ and $(2, 4)$.
     `fibOrder_iterate_two_pow` and `erratum_lemma4_1_repaired` state the guarded identity for
     `2 * k ≤ a` alongside the saturation value `12` (`fibOrder_iterate_two_pow_eq_twelve`) for
     `4 ≤ a < 2 * k`.

4. **Appendix, Item 2 (line 718): omitted factor $5^b$**
   - **Source statement**: The concluding display of item 2 writes
     $z^4(2 \cdot 5^b) = \cdots = z^2(4 \cdot 5^b) = 12$.
   - **Note**: The factor $5^b$ is omitted on the final right-hand side (item 2's prose at
     line 707 states the target fixed point $12 \cdot 5^b$, and for any $b \ge 1$ the equality to
     $12$ fails, e.g., $z^4(2 \cdot 5^1) = 60 \ne 12$).
   - **Lean verification**: `erratum_appendix_item2_counterexample` proves
     $z^4(2 \cdot 5^1) = 60 \ne 12$, and `fibOrder_iterate_two_mul_five_pow` /
     `erratum_appendix_item2_repaired` prove $z^4(2 \cdot 5^b) = 12 \cdot 5^b$ for all $b \ge 0$.

## Source & Attribution

- **Title**: *Dynamics of the Fibonacci Order of Appearance Map*
- **Author(s)**: Molly FitzGibbons, Steven J. Miller, Amanda Verga
- **Copyright**: Copyright © 2023 Molly FitzGibbons, Steven J. Miller, Amanda Verga (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.14501 (`arXiv:2309.14501v1`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, tables, auxiliary lemmas, main theorems (Theorems 1.3, 1.4, and 1.5),
and appendix computations in `main.tex` (`arXiv:2309.14501`) are
formalized inside `namespace Papers.arxiv_2309_14501` on canonical Fibonacci (`Nat.fib`) and
Lehmer rank (`lehmerRank 1 (-1)`) carriers, with zero `sorry`s and relying strictly on standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

Four minor boundary/exponent discrepancies in the source statements and proofs are documented
separately in `## Formalization Notes` and formalized with compiling counterexamples and repaired
versions in [`Errata.lean`](Papers/arxiv_2309_14501/Errata.lean).

## Module Structure & Source Mapping

| Module | Source Correspondence (`arXiv:2309.14501`) | Key Declarations |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2309_14501/Defs.lean) | Defs. 1.1–1.2, Table 1, Lemmas 2.4 & 2.8 | `fibOrder`, `fibOrder_eq_sInf`, `dvd_fib_iff_fibOrder_dvd`, `fibOrder_lcm`, `fibOrder_finset_lcm`, `IsFibFixedPoint`, `fixedPointOrder`, `fibOrder_table_one_to_twelve` |
| [`Auxiliary.lean`](Papers/arxiv_2309_14501/Auxiliary.lean) | Section 2: Lemmas 2.1–2.9 | `fibOrder_two_pow`, `fibOrder_three_pow`, `fibOrder_prime_pow_odd`, `fibOrder_primeFactors_lcm`, `fibOrder_prime_le_succ`, `coprime_prime_fibOrder`, `isFibFixedPoint_iff_eq_five_pow_or_twelve_mul`, `fibOrder_le_two_mul`, `fibOrder_eq_two_mul_iff`, `fiveFreePart` |
| [`FixedPointOrderInf.lean`](Papers/arxiv_2309_14501/FixedPointOrderInf.lean) | Section 3: Lemma 3.1, amended Lemma 3.2 | `fiveFreePart_fibOrder_iterate_five_pow_mul`, `fibOrder_iterate_five_pow_mul_decomp`, `fibOrder_iterate_ten_pow` |
| [`FixedPointOrderInf.lean`](Papers/arxiv_2309_14501/FixedPointOrderInf.lean) | Section 3: Theorem 1.3 | `fixedPointOrder_ten_pow`, `fixedPointOrder_five_pow_mul_eq`, `infinite_fixedPointOrder_eq` |
| [`FixedPointFibers.lean`](Papers/arxiv_2309_14501/FixedPointFibers.lean) | Section 4 & Appendix: amended Lemma 4.1, Lemma 4.2, Appendix Items 1–2 | `fibOrder_iterate_two_pow`, `fibOrder_iterate_two_pow_eq_twelve`, `hasFiniteFixedPointOrder_two_pow`, `fixedPointOrder_two_pow_eq`, `fixedPointOrder_two_pow_eq_ceil`, `fibOrder_iterate_four_mul_five_pow`, `fibOrder_iterate_two_mul_five_pow` |
| [`FixedPointFibers.lean`](Papers/arxiv_2309_14501/FixedPointFibers.lean) | Section 4: Theorem 1.4 | `infinite_iterate_to_twelve_mul_five_pow` |
| [`Termination.lean`](Papers/arxiv_2309_14501/Termination.lean) | Section 5: Lemma 5.1 | `fibOrder_iterate_mul_of_coprime`, `hasFiniteFixedPointOrder_mul_of_coprime` |
| [`Termination.lean`](Papers/arxiv_2309_14501/Termination.lean) | Section 5: Theorem 1.5 | `hasFiniteFixedPointOrder_of_pos`, `exists_isFibFixedPoint_iterate`, `exists_eq_five_pow_or_twelve_mul_iterate` |
| [`Errata.lean`](Papers/arxiv_2309_14501/Errata.lean) | Counterexamples & repairs for Lemmas 3.1, 3.2, 4.1, Proof of Thm 1.3, Appendix Item 2 | `erratum_lemma3_1_counterexample`, `erratum_lemma3_2_counterexample`, `erratum_lemma4_1_counterexample`, `erratum_appendix_item2_counterexample` |
| [`Papers/arxiv_2309_14501/`](Papers/arxiv_2309_14501/) | Top-level umbrella export | Re-exports all six submodules |

## Building & Checking

```bash
lake build
lake exe axioms --module Papers.arxiv_2309_14501
```
