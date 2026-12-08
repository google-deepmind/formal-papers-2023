# Generalized Werner's Formula and Target Sum Problems (`arXiv:2311.03398v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hayato Isa, *"Generalized Werner's formula and the connection between trigonometry with target sum problems"* (`arXiv:2311.03398v1`).

## Formalization Notes

Notes on statement discrepancies between `main.tex` (`arXiv:2311.03398v1`) and the Lean 4 formalization in `Papers/arxiv_2311_03398/`.

### 1. Omitted Factor of $\pi$ in Theorem 6 (`main.tex`, lines 63, 65, 159, 161, 190)

- **Source text**: In Section 1.2 (lines 63 and 65), in the statement of Theorem 6 (lines 159 and 161), and in the concluding display of its proof (line 190), the branches $m \equiv 1 \pmod 4$ and $m \equiv 3 \pmod 4$ are written as
  $$\mp \frac{1}{2^n}(p+q)\big(2T_{e,m}(X_n)-T(X_n)\big).$$
- **Note**: On line 188 of the proof of Theorem 6, the integral over $[-q\pi, p\pi]$ is evaluated as $(p+q)\cdot 2T_{e,m}(X_n)\cdot\pi - (p+q)T(X_n)\pi$, which carries a factor of $\pi$ from $\int_{-q\pi}^{p\pi} 1\,dx = (p+q)\pi$. That factor of $\pi$ was dropped when passing to lines 63, 65, 159, 161, and 190.
- **Concrete counterexample (`Papers.arxiv_2311_03398.theorem6_literal_counterexample`)**: Take $n = 1$, $m = 1 \equiv 1 \pmod 4$, $X_1 = (b_0, b_1) = (1, 1)$, and $p = q = 1$ (so $p + q = 2$ is even). Then $T(X_1) = 1$ (only $+b_1 = 1$), $T_{e,1}(X_1) = 0$ (no solution uses an even number of positive signs on $b_1$), and
  $$\int_{-\pi}^{\pi} \sin(x)\sin(x)\,dx = \int_{-\pi}^{\pi} \sin^2(x)\,dx = \pi,$$
  whereas $-\frac{1}{2^1}(1 + 1)(2 \cdot 0 - 1) = 1 \ne \pi$.
- **Formalized statement**: `Papers.arxiv_2311_03398.integral_prod_sin_cos_eq` includes the factor of $\pi$, giving $\mp \frac{\pi}{2^n}(p+q)\big(2T_{e,m}(X_n)-T(X_n)\big)$ for $m \equiv 1, 3 \pmod 4$.

### 2. Implicit Upper Bound $m \le n$ in Lemma 4 and Theorem 6 (`main.tex`, lines 119, 154)

- **Source text**: Section 1.2 (line 57) introduces $T_{e,m}(X_n)$ under the explicit range $-1 \le m \le n$, whereas Lemma 4 (line 119) and Theorem 6 (line 154) write $-1 \le m \in \mathbb{Z}$ without repeating $m \le n$.
- **Formalized statement**: Because $X_n = \{b_i\}_{i=0}^n$ and $S = \{1, -1\}^n$ have upper index $n$, the products $\prod_{i=0}^m \sin(b_i x)$ and $\prod_{j=1}^m e_j$ require $m \le n$. Both `generalized_werner_formula` and `integral_prod_sin_cos_eq` include `hm1 : -1 ≤ m` and `hmn : m ≤ n`.

### 3. Minor Presentation Typographical Notes (Non-Statement)

- **Section 1.1 (`line 40`)**: The prose introduces the example `nums = [1, 2, 3]` and `target = 0` (line 38) and evaluates `+1 + 2 - 3 = 0` and `-1 - 2 + 3 = 0` (lines 42–46), while line 40 inadvertently writes "target sum of 5".
- **Section 2 (`lines 89, 91, 185`)**: Intermediate display equations write $-b_0 \pm b_2 \pm \dots \pm b_n$ with $\pm b_1$ omitted typographically, while the theorem statements and surrounding lines include all terms $b_1, \dots, b_n$.
- **Section 2 (`line 193`)**: The proof of Theorem 6 writes $\int_{-q\pi}^{p\pi} \sin(nx)\,dx = \frac{1}{n}(\cos nq\pi - \cos np\pi)$ without separating $n = 0$ (where $\sin(0 \cdot x) = 0$ integrates directly to $0$); `integral_sin_int_mul_of_even_add` handles $k = 0$ and $k \ne 0$ separately.

## Source & Attribution

- **Title**: *Generalized Werner's formula and the connection between trigonometry with target sum problems*
- **Author(s)**: Hayato Isa
- **Copyright**: Copyright © 2023 Hayato Isa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03398 (`arXiv:2311.03398v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, worked examples, lemmas, and theorems in `main.tex` are formalized inside `namespace Papers.arxiv_2311_03398` and verified completely (`sorry`-free) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

In `Papers.arxiv_2311_03398.integral_prod_sin_cos_eq` (Theorem 6), the missing factor of $\pi$ in the odd-$m$ branches is restored in accordance with line 188 of the source proof, and the implicit upper bound $m \le n$ on the index range of $X_n = \{b_i\}_{i=0}^n$ is stated explicitly. See `## Formalization Notes` for details and a compiling counterexample to the literal $\pi$-omitted formula.

## Module Overview

- `Papers/arxiv_2311_03398/`: root module re-exporting the formalization.
- `Papers/arxiv_2311_03398/TargetSum.lean`: definitions of $T(X_n)$ (`targetSum`) and $T_{e,m}(X_n)$ (`evenPosTargetSum`), worked examples, and index-swap invariance (`targetSum_swap_zero`, Theorem 1).
- `Papers/arxiv_2311_03398/GeneralizedWerner.lean`: trigonometric orthogonality and parity integrals, Lemma 2 (`integral_sum_cos_eq_targetSum_mul_pi`), Lemma 3 (`prod_cos_eq_sum_cos`), and Lemma 4 ("Generalized Werner's formula", `generalized_werner_formula`).
- `Papers/arxiv_2311_03398/TrigIntegrals.lean`: Theorem 5 (`targetSum_eq_integral_prod_cos`), Theorem 6 (`integral_prod_sin_cos_eq`), concrete evaluations, and the Theorem 6 counterexample (`theorem6_literal_counterexample`).

## Source-to-Lean Correspondence

| Source (`main.tex`) | Lean Declaration (`Papers.arxiv_2311_03398`) | Description |
|:--- |:--- |:--- |
| Section 1.1–1.2 (`lines 50–52`) | `targetSum` | Target sum count $T(X_n)$ for $X_n = \{b_i\}_{i=0}^n$ |
| Section 1.1 (`lines 38–46`) | `targetSum_example_zero_one_two_three` | Worked example $T(0, 1, 2, 3) = 2$ |
| Section 1.2 (`line 57`) | `evenPosTargetSum` | Even-positive-sign target sum count $T_{e,m}(X_n)$ |
| Section 2, Theorem 1 (`lines 71–76`) | `targetSum_swap_zero` | Invariance $T(X_n) = T(Y_n)$ under swapping $b_0$ and $b_k$ ($0 < k \le n$) |
| Section 2, Lemma 2 (`lines 77–95`) | `integral_sum_cos_eq_targetSum_mul_pi` | $\int_0^\pi \sum_{s} \cos((-b_0 + \sum_{i=1}^n e_i b_i)x)\,dx = T(X_n)\pi$ |
| Section 2, Lemma 3 (`lines 97–116`) | `prod_cos_eq_sum_cos` | $\prod_{i=0}^n \cos(b_i x) = 2^{-n} \sum_s \cos((-b_0 + \sum_{i=1}^n e_i b_i)x)$ |
| Section 2, Lemma 4 (`lines 118–139`) | `generalized_werner_formula` | Generalized Werner's formula for $\prod_{i=0}^m \sin(b_i x) \prod_{i=m+1}^n \cos(b_i x)$ |
| Section 2, Theorem 5 (`lines 141–152`) | `targetSum_eq_integral_prod_cos` | $T(X_n) = \frac{2^n}{\pi} \int_0^\pi \prod_{i=0}^n \cos(b_i x)\,dx$ |
| Section 2, Theorem 6 (`lines 154–198`) | `integral_prod_sin_cos_eq` | Evaluation of $\int_{-q\pi}^{p\pi} \prod_{i=0}^m \sin(b_i x)\prod_{i=m+1}^n \cos(b_i x)\,dx$ for even $p + q$ |
