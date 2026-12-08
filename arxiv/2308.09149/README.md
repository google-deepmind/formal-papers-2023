# On the Tower Factorization of Integers

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Jean-Marie De Koninck, William Verreault
- **Title**: *On the tower factorization of integers*
- **Journal**: *The American Mathematical Monthly* **131** (2024), no. 6, 511–518
- **arXiv**: [`arXiv:2308.09149v1`](https://arxiv.org/abs/2308.09149)
- **Lean umbrella**: `Papers.arxiv_2308_09149` (`Papers/arxiv_2308_09149/`)
- **Axioms**: Standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`).

## Scope

This formalization covers all definitions, examples, lemmas, and theorems in Sections 1–7 of
`arXiv:2308.09149v1`, proved unconditionally under standard Lean axioms:

1. **Tower height, unique tower factorization, and characteristic functions (Sections 1–2)**:
   - Recursive tower height $h(n)$ (`towerHeight`), concrete examples $h(65\,536) = 4$ and
     $h(2\,715\,939\,072) = 3$, explicit rooted tree representation `TowerFactorization`, and
     uniqueness (`existsUnique_towerFactorization`) for every positive integer $n \ge 1$.
   - Level sets $D_k = \{n \ge 1 : h(n) = k\}$ (`towerHeightSetEq`) and
     $C_k = \{n \ge 1 : h(n) \le k\}$ (`towerHeightSetLe`), asymptotic natural density
     `HasNatDensity`, additivity $c_k = d_1 + \cdots + d_k$, and characteristic arithmetic
     functions $\lambda_k$ (`towerIndicator`) with $\lambda_1 = \mu^2$,
     $\lambda_{k+1}(n) = \prod_{p \mid n} \lambda_k(v_p(n))$, and multiplicativity.
2. **Wintner's mean-value theorem and square-free density (Sections 2–3)**:
   - Wintner's mean-value theorem (`wintner_mean_value`, `wintner_mean_value_of_LSeries`) and
     the natural density $c_1 = d_1 = 6 / \pi^2$ (`hasNatDensity_squarefree`,
     `hasNatDensity_towerHeightSetLe_one`, `hasNatDensity_towerHeightSetEq_one`).
3. **Euler products and densities $c_k, d_k$ for $k = 2$, $k = 3$, and general $k \ge 2$
   (Sections 3–5)**:
   - Euler product factorization
     $\sum_{n=1}^\infty \lambda_{k+1}(n) n^{-s} = \zeta(s) F_{k+1}(s)$ for $s > 1$
     (`LSeries_towerIndicator_succ_eq_zeta_mul_eulerProdF`), absolute convergence of $F_{k+1}(s)$
     for all $s \ge 1$ (`eulerFactor_sub_one_abs_le`, `multipliable_eulerFactor`), and natural
     densities $c_k = F_k(1)$ and $d_k = c_k - c_{k-1}$ (`hasNatDensity_towerHeightSetLe`,
     `hasNatDensity_towerHeightSetEq`).
   - Counting function $T_k(N) = \#\{1 \le n \le N : h(n) \ge k\}$ (`towerHeightGeCount`), its
     asymptotic density $1 - c_{k-1}$, and table entries $T_3(10) = 0$, $T_3(100) = 4$,
     $T_4(10) = 0$, $T_4(100) = 0$.
4. **Average tower height (Section 6)**:
   - Minimal height-$k$ power towers $2^{(k)}$ (`powerTowerTwo`), Lemma 1
     ($\sum_p p^{-a} < 2 / 2^a$ for $a \ge 2$ and $d_k < 4 / 2^{(k)}$ for $k \ge 2$), and the
     average tower height theorem
     $\lim_{N \to \infty} N^{-1} \sum_{n \le N} h(n) = \sum_{k=1}^\infty k d_k < 7$
     (`tendsto_average_towerHeight`, `tsum_mul_towerHeightEqDensity_lt_seven`).
5. **Consecutive integers with arbitrarily large tower heights (Section 7)**:
   - Concrete triplet $n_0 = 248\,750$ (`triplet_248750`), Chinese Remainder Theorem proof that
     for all $\ell \ge 2$ and $k \ge 2$ there exist infinitely many integers $n$ with
     $h(n + j) \ge k$ for all $0 \le j < \ell$ (`exists_infinite_consecutive_towerHeight_ge`),
     and the lower asymptotic density bound $\ge 1 / 2$ for $M(2)$
     (`half_le_liminf_containsPrimeTwo`).

## Section-to-Module Map

| Paper Section | Lean Module | Key Declarations |
|---|---|---|
| Sections 1–2 (Tower factorization, $D_k, C_k$, $\lambda_k$) | `Papers/arxiv_2308_09149/Basic.lean` | `towerHeight`, `TowerFactorization`, `existsUnique_towerFactorization`, `HasNatDensity`, `towerIndicator`, `towerIndicator_recur`, `towerIndicator_isMultiplicative` |
| Sections 2–3 (Wintner's theorem, $c_1 = d_1 = 6/\pi^2$) | `Papers/arxiv_2308_09149/WintnerAndSquarefree.lean` | `wintner_mean_value`, `wintner_mean_value_of_LSeries`, `hasNatDensity_squarefree`, `hasNatDensity_towerHeightSetLe_one`, `hasNatDensity_towerHeightSetEq_one` |
| Sections 3–5 (Euler products $F_{k+1}(s)$ and convergence) | `Papers/arxiv_2308_09149/EulerProducts.lean` | `eulerInnerSum`, `eulerFactor`, `eulerProdF`, `eulerFactor_sub_one_abs_le`, `multipliable_eulerFactor`, `LSeries_towerIndicator_succ_eq_zeta_mul_eulerProdF`, `hasNatDensity_towerHeightSetLe_succ` |
| Sections 2–5 (Densities $c_k, d_k$ and counts $T_k(N)$) | `Papers/arxiv_2308_09149/Densities.lean` | `towerHeightLeDensity`, `towerHeightEqDensity`, `hasNatDensity_towerHeightSetLe`, `hasNatDensity_towerHeightSetEq`, `towerHeightLeDensity_eq_sum`, `towerHeightGeCount` |
| Sections 6–7 (Lemma 1, average height, consecutive runs) | `Papers/arxiv_2308_09149/AverageAndConsecutive.lean` | `powerTowerTwo`, `tsum_primes_inv_pow_lt`, `towerHeightEqDensity_lt_four_div_powerTowerTwo`, `tsum_mul_towerHeightEqDensity_lt_seven`, `tendsto_average_towerHeight`, `triplet_248750`, `exists_infinite_consecutive_towerHeight_ge`, `half_le_liminf_containsPrimeTwo` |

## Source & Attribution

- **Title**: *On the tower factorization of integers*
- **Authors**: Jean-Marie De Koninck, William Verreault
- **Copyright**: Copyright © 2023 Jean-Marie De Koninck and William Verreault, retained under CC BY 4.0
- **Source**: <https://arxiv.org/abs/2308.09149> (`arXiv:2308.09149v1`; published in *Amer. Math. Monthly* **131** (2024), no. 6, 511–518)
- **License**: Creative Commons Attribution 4.0 International (<https://creativecommons.org/licenses/by/4.0/>; full legal code at <https://creativecommons.org/licenses/by/4.0/legalcode>), provided without warranties (Section 5 of CC BY 4.0).
- **Adaptation notice**: The Lean 4 files in `Papers/arxiv_2308_09149/` and `Papers/arxiv_2308_09149/` together with `README.md` are an AI-generated Lean 4 formalization adapted from the source preprint. No endorsement by the original authors is implied.
