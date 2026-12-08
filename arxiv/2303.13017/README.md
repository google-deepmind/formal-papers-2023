# Directed Graphs of Integers with Arcs Determined by an Arithmetic Function

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2303.13017v1`, *Directed graphs of integers with arcs determined by an arithmetic function*, by Phakhinkon Napp Phunphayap, Passawan Noppakaew, and Prapanpong Pongsriiam.

## Source & Attribution

- **Title**: *Directed graphs of integers with arcs determined by an arithmetic function*
- **Authors**: Phakhinkon Napp Phunphayap, Passawan Noppakaew, and Prapanpong Pongsriiam
- **Source**: `arXiv:2303.13017v1` — https://arxiv.org/abs/2303.13017 (submitted 2023-03-22)
- **Copyright**: Copyright © 2023 Phakhinkon Napp Phunphayap, Passawan Noppakaew, and Prapanpong Pongsriiam (retained under the source license).
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: The source work and this adaptation are provided "as-is" and without warranties of any kind, as set forth in Section 5 of `CC BY 4.0`.
- **Modification / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2303_13017/` (and `Papers/arxiv_2303_13017/`) together with `README.md` constitute an AI-generated formalization adapted from the source preprint `arXiv:2303.13017v1`, translating its mathematical definitions, theorems, examples, and proofs into machine-checked Lean 4.
- **Non-Endorsement Notice**: Nothing in this formalization constitutes or implies endorsement by the original authors or licensors.

## Mathematical Scope

Every formalizable definition, theorem, example, and proved remark in Sections 1–3 of `arXiv:2303.13017v1` is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), using no external megatheorems and no open-conjecture hypotheses:

- **Positive-integer digraph model**: Following the paper's convention that $\mathbb{N} = \{1, 2, 3, \dots\}$ denotes the positive integers, vertices are modeled on Mathlib's `ℕ+` (`PNat`) via `Digraph ℕ+`. Given `g : ℕ → ℕ`, there is a `g`-arc from `n : ℕ+` to `u : ℕ+` (`(ArithmeticFunction.arcDigraph g).Adj n u`) when `n ∣ N` and `g N = u` for some `N : ℕ+`, with out-neighborhood $\mathrm{Out}(g, n)$ given by `ArithmeticFunction.arcOutSet g n : Set ℕ+` (`PaperLib.Combinatorics.Digraph.DivisibilityArc`), recalled inside `namespace Papers.arxiv_2303_13017` as `Papers.arxiv_2303_13017.arcDigraph`, `Papers.arxiv_2303_13017.arcOutSet`, and `Papers.arxiv_2303_13017.arcInSet`.
- **Base-$b$ sum-of-digits arcs ($s_b$, `ArithmeticFunction.digitSum b` / `Papers.arxiv_2303_13017.digitSum b`)**:
  - Divisibility bound $\mathrm{Out}(s_b, n) \subseteq \{u \in \mathbb{N}^+ \mid u \equiv 0 \pmod{\gcd(b - 1, n)}\}$ and cofiniteness characterization $\mathrm{Out}(s_b, n)^{\mathrm{c}}$ finite $\iff \gcd(b - 1, n) = 1$ via Euler's totient theorem and the two-generator Frobenius threshold (Theorem 1).
  - Containment of all positive multiples of $s_b(n)$ and infinitude of $\mathrm{Out}(s_b, n)$ for all $b \ge 2$ and $n \ge 1$ (Theorem 2).
  - Characterization $\mathrm{Out}(s_b, n) = \mathbb{N}^+$ if and only if $\gcd(b - 1, n) = 1$ and every prime divisor of $n$ divides $b$ (Theorem 3 and accompanying remark).
  - Strict-inclusion and equality witnesses $(b, n) = (10, 33)$ with $3 \notin \mathrm{Out}(s_{10}, 33)$ (Example 4) and $(b, n) = (10, 3)$ (Example 5).
- **Divisor and prime-factor counting arcs ($\tau, \omega, \Omega$)**:
  - For $\tau = \sigma_0$ (`ArithmeticFunction.sigma 0`): lower bound $u \ge \tau(n)$, fullness characterization $n = 1$, prime-power formula $\mathrm{Out}(\tau, p^k) = \{u \in \mathbb{N}^+ \mid u \ge k + 1\}$, cofiniteness characterization $n = p^k$ ($k \ge 0$), unconditional infinitude via $2^\ell \tau(n) \in \mathrm{Out}(\tau, n)$ (Theorem 6), and equality characterization $\mathrm{Out}(\tau, n) = \{u \in \mathbb{N}^+ \mid u \ge \tau(n)\} \iff n = p^k$ via $\tau(n) + 1 \notin \mathrm{Out}(\tau, n)$ for composite non-prime-powers (Theorem 7).
  - For $\omega$ (`ArithmeticFunction.cardDistinctFactors`): exact identity $\mathrm{Out}(\omega, n) = \{u \in \mathbb{N}^+ \mid u \ge \omega(n)\}$, unconditional cofiniteness, and fullness characterization $n = p^k$ ($k \ge 0$) (Theorem 8).
  - For $\Omega$ (`ArithmeticFunction.cardFactors`): exact identity $\mathrm{Out}(\Omega, n) = \{u \in \mathbb{N}^+ \mid u \ge \Omega(n)\}$, unconditional cofiniteness, and fullness characterization $n = 1$ or $n$ prime (Theorem 9).
- **Section 3 open questions and proved remarks**: Questions 1–10 pose exploratory open problems; the three proved observations within Questions 1, 3, and 4 and the $(e, b)$-happy function $S_{e,b}$ from Question 10 (`happyFunction`, `happyFunction_one_eq_digitSum`) are formalized in `DigitSumArcs.lean`.

## Section-to-Module Mapping

| Paper Section / Item (`arXiv:2303.13017v1`) | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| Section 1 (`g`-arcs, $\mathrm{Out}(g, n)$), Section 2 ($s_b$ definition & examples), Section 3 Question 5 ($\mathrm{In}(g, n)$) | `Papers/arxiv_2303_13017/Defs.lean` | `Papers.arxiv_2303_13017.arcDigraph`, `Papers.arxiv_2303_13017.arcOutSet`, `Papers.arxiv_2303_13017.arcInSet`, `Papers.arxiv_2303_13017.digitSum`, `Papers.arxiv_2303_13017.digitSum_ten_123`, `Papers.arxiv_2303_13017.digitSum_five_123` |
| Section 2, Theorems 1–3, Examples 4–5, and Section 3 Questions 1, 3, 4, 10 | `Papers/arxiv_2303_13017/DigitSumArcs.lean` | `Papers.arxiv_2303_13017.arcOutSet_digitSum_subset_modEq_zero`, `Papers.arxiv_2303_13017.arcOutSet_digitSum_compl_finite_iff`, `Papers.arxiv_2303_13017.multiples_subset_arcOutSet_digitSum`, `Papers.arxiv_2303_13017.arcOutSet_digitSum_infinite`, `Papers.arxiv_2303_13017.arcOutSet_digitSum_eq_univ_iff`, `Papers.arxiv_2303_13017.notMem_arcOutSet_digitSum_ten_thirtyThree`, `Papers.arxiv_2303_13017.arcOutSet_digitSum_ten_three_eq`, `Papers.arxiv_2303_13017.happyFunction` |
| Section 2, Theorems 6–9 ($\tau = \sigma_0$, $\omega$, $\Omega$) | `Papers/arxiv_2303_13017/DivisorOmegaArcs.lean` | `Papers.arxiv_2303_13017.arcOutSet_sigma_zero_subset`, `Papers.arxiv_2303_13017.arcOutSet_sigma_zero_eq_univ_iff`, `Papers.arxiv_2303_13017.arcOutSet_sigma_zero_compl_finite_iff`, `Papers.arxiv_2303_13017.arcOutSet_sigma_zero_infinite`, `Papers.arxiv_2303_13017.arcOutSet_sigma_zero_eq_setOf_ge_iff`, `Papers.arxiv_2303_13017.arcOutSet_cardDistinctFactors_eq`, `Papers.arxiv_2303_13017.arcOutSet_cardDistinctFactors_eq_univ_iff`, `Papers.arxiv_2303_13017.arcOutSet_cardFactors_eq`, `Papers.arxiv_2303_13017.arcOutSet_cardFactors_eq_univ_iff` |
| Umbrella export | `Papers/arxiv_2303_13017/` | Re-exports `Defs`, `DigitSumArcs`, and `DivisorOmegaArcs` |

## Formalization Notes

None.
