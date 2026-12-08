# A Dombi Counterexample with Positive Lower Density (`arXiv:2302.02138v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization of Jeffrey Shallit, *"A Dombi Counterexample with Positive Lower Density"* (`arXiv:2302.02138v1`, dated `2023-02-04`), proved unconditionally in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms, conditional conjectures, or unformalized sections.

## Source & Attribution

- **Title**: *A Dombi Counterexample with Positive Lower Density*
- **Author**: Jeffrey Shallit (School of Computer Science, University of Waterloo)
- **Copyright**: Copyright © 2023 Jeffrey Shallit (retained by the author under the CC BY 4.0 license)
- **Source**: https://arxiv.org/abs/2302.02138 (`arXiv:2302.02138v1`, publication date `2023-02-04`; compiled LaTeX source `examp.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source work is offered as-is and provided without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2302_02138/`, `Papers/arxiv_2302_02138/*.lean`, and `Papers/arxiv_2302_02138/README.md`) is an AI-generated formalization adapted from the source preprint: mathematical definitions, automata, generating-function identities, linear-representation verifications, density computations, and inductive proofs are translated and formalized in Lean 4, and the reachable-vector cardinality note at line 302 (`260` rather than `268`) is documented under `## Formalization Notes` below. No endorsement by or affiliation with the original author or copyright holder is implied.

## Formalization Notes

- **Reachable-vector cardinality of `(v', γ', w')` (`examp.tex:302`, `arXiv:2302.02138v1`)**: Following the explicit rank-$16$ rational linear representation `(v', γ', w')` on lines 223–299, line 302 states that the set $S = \{ v' \gamma'(x) \mid x \in \{0, 1\}^* \}$ of reachable row vectors has cardinality $268$. Direct breadth-first enumeration in Lean on the exact matrix and vector entries (`Papers.arxiv_2302_02138.shallitLinRep`) proves that $S$ is finite with exact cardinality `260` (`Papers.arxiv_2302_02138.ncard_range_evalVec_shallitLinRep` and `Papers.arxiv_2302_02138.ncard_range_evalVec_shallitLinRep_ne_268`), verified by exhibiting all $260$ integer-scaled vectors $552 \cdot v \in \mathbb{Z}^{16}$ in strictly lexicographical order, checking exact closure under $\gamma'(0)$ and $\gamma'(1)$, and witnessing reachability from $v'$ via a BFS tree of depth $\le 12$. The minimal DFAO for $f$ likewise has $260$ states, while all outputs, the $28$-element range of $f$, the lower bound $f(n) \ge -18$, and all downstream results (Proposition 1 and Theorem 2) hold unconditionally as stated.
- **Minor proof-display typos in Proposition 1 (`examp.tex:140,144`, `arXiv:2302.02138v1`)**: In the proof of Proposition 1, line 144 writes $\liminf$ (rather than $\limsup$/$\lim$) for the upper density limit along $4^n$, and lines 140 and 144 write $D_X$ for $D_F$. Proposition 1 itself ($\underline{d}(F) = 1/9$, $\overline{d}(F) = 1/3$) is exact and formalized unconditionally in `Density.lean`.
- **Constructive automata and generating-function proofs (`examp.tex:174–219`, `arXiv:2302.02138v1`)**: The informal prose describing intermediate `Walnut` computations ($143$-, $446$-, and $1178$-state automata/linear representations) is formalized via self-contained constructive Lean proofs (`shallitSumTriplesDFA`, exact $\mathbb{Z}[\![X]\!]$ functional equations, and all-word equivalence for `shallitLinRep`).

## Scope & Overview

For $A \subseteq \mathbb{N}$ and $k \in \mathbb{N}$, let $r(k, A, n)$ (`Set.tupleRepCount A k n`) count the ordered $k$-tuples in $A^k$ summing to $n$. Dombi (2002) conjectured that if $A$ is co-infinite (equivalently, $F := \mathbb{N} \setminus A$ is infinite), then $(r(3, A, n))_{n \ge 0}$ cannot be strictly increasing. Shallit constructs the $2$-automatic set

$$F = \{3, 12, 13, 14, 15, 48, 49, 50, \dots\} = \bigcup_{k \ge 0} [3 \cdot 4^k, 4^{k+1})$$

of natural numbers whose binary expansion has even length and begins with `11`, sets $A := \mathbb{N} \setminus F$, and proves:

1. **Positive lower density (`Density.lean`, Proposition 1)**:
   - $\underline{d}(F) = \liminf_{n \to \infty} D_F(n) = 1/9 > 0$ (`Papers.arxiv_2302_02138.lowerAsymptoticDensity_shallitSet`),
   - $\overline{d}(F) = \limsup_{n \to \infty} D_F(n) = 1/3$ (`Papers.arxiv_2302_02138.upperNaturalDensity_shallitSet`).
2. **Automata and sum-triple regularity (`Defs.lean`, Figure 1 & Walnut $G$)**:
   - Equivalence of the base-$2$ expansion definition, the interval union $\bigcup_{k \ge 0} [3 \cdot 4^k, 4^{k+1})$, and the $5$-state Figure 1 automaton `Papers.arxiv_2302_02138.shallitDFA` (`0 -> 01`, `1 -> 23`, `2 -> 22`, `3 -> 44`, `4 -> 33`), proving `TauCeti.IsAutomatic 2` for $F$ and $A$.
   - Constructive finite-state carry-adder product DFA `Papers.arxiv_2302_02138.shallitSumTriplesDFA` recognizing $G = \{(n, i, j, k) : n = i + j + k,\; i, j, k \in A\}$ over padded least-significant-digit-first binary tuple words.
3. **Generating-function proof & $2$-automaticity (`GeneratingFunction.lean`)**:
   - Exact functional equations in $\mathbb{Z}[\![X]\!]$ for the indicator series $A(X)$, $(1 - X) A(X)^2$, $(1 - X) A(X)^3$, and $f(n) := d(n) - 4 d(\lfloor n / 4 \rfloor)$ (using standard convention $r(3, A, -1) = 0$ so $d(0) = 1$).
   - Closure of the recurrence $5$-tuple under base-$4$ transitions on a $27$-element invariant set (`Papers.arxiv_2302_02138.invariant27Finset`), establishing $f(n) \ge -18$, i.e. $d(n) \ge 4 d(\lfloor n / 4 \rfloor) - 18$ for all $n \in \mathbb{N}$, exact $28$-element range $\{-18, -15, \dots, 18\}$ of $f$, and a constructive binary MSB DFAO `Papers.arxiv_2302_02138.gfBinDFAO` certifying `TauCeti.IsAutomatic 2 shallitF`.
4. **Explicit rank-$16$ linear representation (`LinearRep.lean`, lines 223–312)**:
   - Direct Lean formalization of the rational rank-$16$ linear representation `(v', γ', w')` over $\mathbb{Q}$ from `examp.tex` lines 223–299 (`Papers.arxiv_2302_02138.shallitLinRep`).
   - Exact integer-scaled (`552 • v`) kernel verification that the reachable vector set `Set.range shallitLinRep.evalVec` is finite with exact cardinality `260` (correcting `268` at `examp.tex` line 302; see `## Formalization Notes`), constructs the restricted DFAO `Papers.arxiv_2302_02138.shallitLinRepDFAO`, proves `shallitLinRep.eval w = shallitF (val_2(w))` on all binary words $w \in \{0, 1\}^*$, and confirms the $28$-element output range.
5. **Inductive lower bound, Theorem 2 & refutation (`MainTheorem.lean`)**:
   - Finite verification of $d(n) > 0$ for $0 \le n < 87$ and $5 d(n) > n + 35$ for $87 \le n < 348$, followed by strong induction yielding $d(n) > n / 5 + 7$ for all $n \ge 87$ and $d(n) > 0$ for all $n \in \mathbb{N}$.
   - Strict monotonicity `StrictMono shallitRep3` (Theorem 2), refutation `¬ dombiConjecture 3`, and the combined theorem `Papers.arxiv_2302_02138.exists_dombiCounterexample_pos_lowerDensity`.

## Module Mapping

| Module | Source correspondence (`examp.tex`) | Main contents |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2302_02138/Defs.lean) | Lines 76–115, 154–187, Fig. 1 | `dombiConjecture`, `shallitSet`, `shallitCompl`, `shallitDFA`, `shallitDFAO`, `shallitSumTriplesDFA`, `shallitRep3`, `shallitDiff`, `shallitF` |
| [`Density.lean`](Papers/arxiv_2302_02138/Density.lean) | Lines 117–147, Prop. 1 | Exact prefix counts on $[4^k, 4^{k+1}]$ and $\underline{d}(F) = 1/9$, $\overline{d}(F) = 1/3$ |
| [`GeneratingFunction.lean`](Papers/arxiv_2302_02138/GeneratingFunction.lean) | Lines 154–171, Eq. (1), 309–312 | $\mathbb{Z}[\![X]\!]$ functional equations, $27$-state invariant, $f(n) \ge -18$, $28$-element range, `gfBinDFAO`, computable evaluators |
| [`LinearRep.lean`](Papers/arxiv_2302_02138/LinearRep.lean) | Lines 189–312 | Explicit rank-$16$ `(v', γ', w')`, `260`-state reachable closure (`≠ 268`), `shallitLinRepDFAO`, all-word equivalence with `shallitF` |
| [`MainTheorem.lean`](Papers/arxiv_2302_02138/MainTheorem.lean) | Lines 75–97, 149–162, 314–327, Thm. 2 | Base checks `< 87` and `87..347`, $d(n) > n/5 + 7$, `StrictMono shallitRep3`, `¬ dombiConjecture 3` |

Reused shared libraries include `PaperLib.Combinatorics.Additive.TupleRepCount` (ordered $k$-tuple representation counts and power-series indicator powers), `PaperLib.Combinatorics.Additive.ProgressionDensity` (lower and upper asymptotic density), and `PaperLib.Computability.AutomaticSequence.LinearRepresentation` (finite-reachability automaticity criteria for matrix linear representations).
