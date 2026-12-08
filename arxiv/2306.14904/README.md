# Determining Smallest Path Size of Multiplication Transducers Without a Restricted Digit Set (`arXiv:2306.14904`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Aditya Mittal and Karthik Mittal, *"Determining Smallest Path Size of Multiplication Transducers Without a Restricted Digit Set"* (`arXiv:2306.14904`), verified solely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

All definitions and theorems live in `namespace Papers.arxiv_2306_14904`, building directly on `Cslib.LTS`, `Cslib.Automata.Transducer`, Mathlib's `Digraph`, `Nat.ofDigits` / `Nat.digits`, and `Nat.log`. All compiled mathematical statements in Sections 1, 3, and 4.1 are formalized: Corollary 2 holds as stated for all $n \ge 3$ and $b \ge 2$, while Conjecture 1, Theorem 1, and Corollary 1 are formalized in sharp repaired form alongside compiling counterexamples to the literal discrepancies noted in `## Formalization Notes`.

## Source & Attribution

- **Title**: *Determining Smallest Path Size of Multiplication Transducers Without a Restricted Digit Set*
- **Author(s)**: Aditya Mittal, Karthik Mittal
- **Copyright**: Copyright © 2023 Aditya Mittal, Karthik Mittal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.14904 (`arXiv:2306.14904v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

| Module | Summary |
| :--- | :--- |
| `Papers/arxiv_2306_14904/` | Public umbrella re-exporting all modules of the formalization. |
| `Papers/arxiv_2306_14904/Defs.lean` | `MulTransducer b` (with `multiplier : ℕ`, carry states `Fin T.multiplier`, digits `Fin b`), `toLTS` (`Cslib.LTS`), `toDigraph` (`Digraph`), `Cslib.Automata.Transducer` instance, deterministic runs, fundamental base-`b` multiplication correctness (`translates_ofDigits_eq`), closed-loop predicates (`IsClosedWalk`, `IsClosedLoop`, `IsNonzeroReadLoop`), minimum lengths, and `canonicalCarry`. |
| `Papers/arxiv_2306_14904/ShortestLoop.lean` | Sharp repaired Conjecture 1 (`conjecture_1_repaired`), sharp repaired Theorem 1 (`theorem_1_repaired`, `theorem_1_nonzeroRead`), sharp repaired Corollary 1 (`corollary_1_repaired`, `corollary_1_nonzeroRead`), exact `2 ≤ m < b` length-`3` characterization (`minClosedLoopLength_of_lt_base`), and complete Corollary 2 (`corollary_2_range`, `corollary_2_set_eq`, `corollary_2_card`, `corollary_2_finset_card`). |
| `Papers/arxiv_2306_14904/Counterexamples.lean` | Real-logarithm form of repaired Corollary 1 (`nat_log_eq_floor_real_log`, `corollary_1_repaired_real_log`), compiling counterexamples under standard Lean axioms for the three literal discrepancies documented in `## Formalization Notes`, verification of the paper's worked examples (Sections 1.1, 1.2, and 3), and a joint non-vacuity witness (`nonvacuity_main_results`). |
| `Papers/arxiv_2306_14904/QuotientSets.lean` | Section 4.1 restricted-digit number sets `S(b; D)` (`digitSetNumbers`), quotient sets `Q(b; D)` (`quotientSet`), `Finsupp` series equivalence, unrestricted-digit identities `S = ℕ` and `Q = ℕ`, and exact transducer closed-loop characterization `mem_quotientSet_iff_exists_restricted_loop`. |

## Correspondence with the Source Paper

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2306_14904` | Status |
| :--- | :--- | :--- |
| Section 1.1, Eqs. (2)–(5) (`main.tex:97–110`) | `MulTransducer`, `MulTransducer.toLTS`, `MulTransducer.toDigraph`, `MulTransducer.instCslibTransducer`, `MulTransducer.ofDigits_writeDigits_add`, `MulTransducer.translates_ofDigits_eq` | Faithful |
| Section 1.1 Example (`main.tex:65–96`) | `example_base10_mul6` | Faithful |
| Section 1.2 Base 3 Example (`main.tex:122–161`) | `example_base3_mul4` | Faithful |
| Conjecture 1 (`main.tex:254–260`) | `canonicalCarry`, `MulTransducer.conjecture_1_repaired`, `MulTransducer.exists_closedLoop_length_three_of_lt_base`, `theorem_1_nonzero_carry_counterexample_two_three`, `shortest_closed_loop_not_unique_base3_mul4` | Repaired (see Notes 2 & 3) |
| Theorem 1 (`main.tex:266–282`) | `MulTransducer.theorem_1_repaired`, `MulTransducer.theorem_1_nonzeroRead`, `theorem_1_nonzero_carry_counterexample_two_three`, `shortest_closed_loop_not_unique_base3_mul10` | Repaired (see Notes 2 & 3) |
| Section 3 Worked Example (`main.tex:285–312`) | `example_base3_mul10` | Faithful |
| Corollary 1 (`main.tex:315–326`) | `MulTransducer.corollary_1_repaired`, `MulTransducer.corollary_1_repaired_real_log`, `MulTransducer.corollary_1_nonzeroRead`, `corollary_1_literal_false`, `corollary_1_nonzeroRead_literal_false` | Repaired (see Note 1) |
| Corollary 2 (`main.tex:329–342`) | `MulTransducer.minClosedLoopLength_mono`, `MulTransducer.minClosedLoopLength_pow_pred`, `MulTransducer.minClosedLoopLength_pow_pred_sub_one`, `MulTransducer.minClosedLoopLength_pow_sub_one`, `MulTransducer.minClosedLoopLength_pow`, `MulTransducer.corollary_2_range`, `MulTransducer.corollary_2_set_eq`, `MulTransducer.corollary_2_card`, `MulTransducer.corollary_2_finset_card` | Faithful |
| Section 4.1, Eqs. (6)–(7) (`main.tex:350–374`) | `digitSetNumbers`, `quotientSet`, `mem_digitSetNumbers_iff_finsupp`, `digitSetNumbers_full`, `quotientSet_full`, `mem_quotientSet_iff_exists_restricted_loop`, `example_digitSetNumbers_base3` | Faithful |

## Formalization Notes

During formalization of `arXiv:2306.14904`, three discrepancies between literal statements in Section 3 and the underlying transducer arithmetic were identified, witnessed by compiling Lean 4 counterexamples under standard Lean axioms, and paired with sharp repairs that recover Corollary 2 in full.

1. **Corollary 1 (`main.tex:315–326`, `arXiv:2306.14904`) — Radical vs. logarithmic length formula.**
   Corollary 1 states the shortest closed-loop length as $\lfloor m^{1/b} \rfloor + 2$ for $b \ge 2$. In the proof (`main.tex:326`), the termination inequality $m < b^{l_w}$ (with $l_w = l_p + 1$ write digits and $l_p$ nonzero intermediate carries, so $b^{l_p} \le m < b^{l_p + 1}$) is inverted as $\lfloor m^{1/b} \rfloor$ instead of $\lfloor \log_b m \rfloor$.
   - *Counterexamples:* `corollary_1_counterexample_two_eight` at $(b, m) = (2, 8)$ (true length $5$ vs. $\lfloor 8^{1/2} \rfloor + 2 = 4$), `corollary_1_counterexample_three_eight` at $(b, m) = (3, 8)$ (true length $3$ vs. $\lfloor 8^{1/3} \rfloor + 2 = 4$, showing the discrepancy has both signs), `corollary_1_counterexample_two_twentyfive` at $(b, m) = (2, 25)$ (inside Corollary 2's range $n = 5 \ge 3$, true length $6$ vs. $\lfloor 25^{1/2} \rfloor + 2 = 7$), and the universal refutations `corollary_1_literal_false` and `corollary_1_nonzeroRead_literal_false`.
   - *Sharp repair:* `MulTransducer.corollary_1_repaired` and `MulTransducer.corollary_1_repaired_real_log` establish that for all $b \ge 2$ and $m \ge b$, `T.minClosedLoopLength = Nat.log b m + 2 = ⌊Real.log m / Real.log b⌋₊ + 2` (and `MulTransducer.corollary_1_nonzeroRead` establishes `T.minNonzeroReadLoopLength = Nat.log b m + 2` for all $b \ge 2, m \ge 1$). This corrected formula agrees identically with Corollary 2's range $[b^{n-1}, b^n - 1]$ for all $n \ge 3$.

2. **Conjecture 1 and Theorem 1 (`main.tex:254–273`, `arXiv:2306.14904`) — Regime $1 < m < b$ under the nonzero-carry condition.**
   Conjecture 1 quantifies over all natural numbers $b, m > 1$ with $c_1 = \lfloor m / b \rfloor$, whereas the proof of Theorem 1 (`main.tex:273`) requires the closed loop to contain a nonzero carry state $c_i \ne 0$. When $1 < m < b$, $\lfloor m / b \rfloor = 0$ and no run with read value $r = 1$ ever leaves carry state $0$.
   - *Counterexample:* `theorem_1_nonzero_carry_counterexample_two_three` at $(b, m) = (3, 2)$ proves `canonicalCarry 2 3 1 = 0`, shows that no run with $r = 1$ forms an `IsClosedLoop`, and exhibits the shortest nonzero-carry closed loop $[0, 1, 0]$ of length $3$ with $r = 2$ and $w = 4$.
   - *Sharp repair:* For $b \ge 2$ and $m \ge b$, the Conjecture 1 carry sequence visits strictly positive distinct carries and achieves minimum length (`MulTransducer.conjecture_1_repaired`). For $2 \le m < b$, `MulTransducer.exists_closedLoop_length_three_of_lt_base` and `MulTransducer.minClosedLoopLength_of_lt_base` prove that the shortest nonzero-carry closed loop is $[0, 1, 0]$ of length $3$, realized by $r_0 = \lceil b / m \rceil, r_1 = 0$. Under the alternative convention allowing the 1-step self-loop $0 \to 0$ with nonzero read digit (`IsNonzeroReadLoop`), `MulTransducer.theorem_1_nonzeroRead` holds uniformly for all $b \ge 2, m \ge 1$.

3. **Conjecture 1 and Theorem 1 (`main.tex:254–270`, `arXiv:2306.14904`) — Non-uniqueness of minimum-length closed loops.**
   Both statements speak of *the* shortest closed loop, whereas whenever $2m < b^{\lfloor \log_b m \rfloor + 1}$ there exist multiple distinct simple closed loops of the same minimum length with different carry sequences and read/write values $r > 1, w = rm > m$.
   - *Counterexamples:* `shortest_closed_loop_not_unique_base3_mul4` on $T_{4, 3}$ (`[0, 1, 0]` vs. `[0, 2, 0]`, both length $3$) and `shortest_closed_loop_not_unique_base3_mul10` on the paper's Section 3 example $T_{10, 3}$ (`[0, 3, 1, 0]` with $r = 1, w = 10$ vs. `[0, 6, 2, 0]` with $r = 2, w = 20$, both length $4$).
   - *Sharp repair:* For all $b \ge 2$ and $m \ge b$, `MulTransducer.conjecture_1_repaired` proves that the Conjecture 1 path achieves minimum length and is the *unique pointwise-minimal* simple closed loop (`canonicalCarry m b i ≤ (cs[i]).val` for every simple closed loop `cs`), and `MulTransducer.theorem_1_repaired` proves that any read sequence realizing this canonical path is uniquely `r₀ = 1, r_i = 0` (`i ≥ 1`), giving $r = 1$ and $w = m$.
