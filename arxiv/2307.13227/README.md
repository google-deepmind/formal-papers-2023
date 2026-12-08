# Formalization of `arXiv:2307.13227`: Regular Graphs to Induce Even Periodic Grover Walks

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: Sho Kubota, Hiroto Sekido, and Kiyoto Yoshino, *Regular graphs to induce even periodic Grover walks*, `arXiv:2307.13227` (`main.tex`).
- **Umbrella target**: `Papers.arxiv_2307_13227` (`Papers/arxiv_2307_13227/`).
- **Axiom status**: **standard Lean axioms** across all `PaperLib` and `Papers.arxiv_2307_13227` modules — every theorem depends exclusively on `[propext, Classical.choice, Quot.sound]`, with **zero** custom axioms and **zero** `sorry`s.
- **Namespace convention**: All paper-specific Lean declarations in `Papers/arxiv_2307_13227/*.lean` live inside `namespace Papers.arxiv_2307_13227` (omitted as a prefix below for brevity).

---

## Formalization Notes

The notes below record side-condition omissions, implicit conventions, and proof-step adjustments relative to `main.tex`, together with their compiling Lean boundary-case counterexamples and formalized formulations.

---

### Note 1: Unlabeled Spectral Mapping Theorem requires $|V| \ge 2$

1. **Source location**: `main.tex`, lines 234–243 (Section 2.2, unlabeled theorem citing `[SMT]`).
2. **Counterexample explanation**:
   The theorem states that for any connected graph $G = (V, E)$,
   $$\operatorname{Spec}(U) = \{ e^{\pm i\arccos(\lambda_T)} \mid \lambda_T \in \operatorname{Spec}(T) \} \cup [1]^{M_1} \cup [-1]^{M_{-1}}$$
   with $M_1 = |E| - |V| + 1$ and $M_{-1} = |E| - |V| + \dim \ker(T + I)$.
   Take $G = K_1 = (\bot : \mathrm{SimpleGraph}\ (\mathrm{Fin}\ 1))$. Then $G$ is finite and connected with $|V| = 1$ and $|E| = 0$. Since every vertex has degree $0$, $\mathcal{A}(K_1) = \emptyset$, so $U(K_1)$ is the empty $0 \times 0$ matrix and $\operatorname{Spec}(U) = \emptyset$. However, $T(K_1) = [0]$ has eigenvalue $0$, yielding $\{e^{\pm i\arccos(0)}\} = \{i, -i\} \neq \emptyset$ on the right-hand side, and $M_{-1} = 0 - 1 + \dim \ker(I_1) = -1 < 0$. Notice also that Section 2 explicitly includes connected $0$-regular $K_1$ as a graph prior to Lemma 2.5.
3. **Lean 4 counterexample and formalization**:
   - `SimpleGraph.not_roots_charpoly_groverMatrix_bot_fin_one` in `PaperLib/Combinatorics/SpectralGraph/GroverSpectrum.lean`
   - `SimpleGraph.not_smt_bot_fin_one` in `Papers/arxiv_2307_13227/Preliminaries.lean`
4. **Sharp amended theorem**:
   - `SimpleGraph.Connected.roots_charpoly_groverMatrix` in `PaperLib/Combinatorics/SpectralGraph/GroverSpectrum.lean`, which adds the sharp hypothesis `h2 : 2 ≤ Fintype.card V` (alongside `SimpleGraph.roots_charpoly_groverMatrix_of_degree_pos`, which requires `∀ v, 0 < G.degree v`). Notice the main classification theorems in Sections 3 and 4 only invoke the SMT after ruling out $|V| = 1$ (since $K_1$ has period $1 \neq 2l$), so the main theorem holds as stated.

---

### Note 2: Handshaking trace lemma (Lemma 2.5) requires $k > 0$

1. **Source location**: `main.tex`, lines 286–292 (Section 2.2, Lemma 2.5, Equation (2)).
2. **Counterexample explanation**:
   Lemma 2.5 states that for any $k$-regular graph $G$ with $n$ vertices, $\operatorname{tr}(T^2) = n / k$ (equivalently $k \operatorname{tr}(T^2) = n$). When $k = 0$, on $G = K_1 = (\bot : \mathrm{SimpleGraph}\ (\mathrm{Fin}\ 1))$, $G$ is connected and $0$-regular with $n = 1$ and $T = 0$, so $k \operatorname{tr}(T^2) = 0 \neq 1 = n$ (and in real arithmetic with totalized division `/ 0 = 0`, `tr(T^2) = 0 = 1 / 0` gives the illusion of equality only via division-by-zero collapse while cross-multiplication fails).
3. **Lean 4 counterexample and formalization**:
   - `SimpleGraph.not_mul_trace_symNormAdjMatrix_sq_bot_fin_one` in `Papers/arxiv_2307_13227/Preliminaries.lean`
4. **Sharp amended theorems**:
   - `SimpleGraph.trace_symNormAdjMatrix_sq_of_regular` in `PaperLib/Combinatorics/SpectralGraph/GroverWalk.lean`
   - `SimpleGraph.sum_sq_roots_charpoly_symNormAdjMatrix_of_regular` and `SimpleGraph.mul_trace_symNormAdjMatrix_sq_of_regular` in `Papers/arxiv_2307_13227/Preliminaries.lean`
   All require the sharp positivity hypothesis `0 < k`.

---

### Note 3: Unconditional boundary term $d' = l$ in Equations (6), (7), and the Section 4 proof

1. **Source location**: `main.tex`, lines 689–757 (Section 4, proof of Theorem 4.10: Equations (6) at line 710 and (7) at line 745, and the intermediate lines 692, 706, 716, 738–740, 754–757).
2. **Counterexample explanation**:
   In the proof of Theorem 4.10, Lemma 4.3 (which requires $m \ge 3$) and Corollary 4.9 (which requires $l \ge 3$) are applied across all $d \in D(2l)$ and $d' \in D(l)$, including the boundary divisor $d' = l$ (corresponding to $m = 2l / d' = 2$ and $m = 2l / (2d') = 1$):
   - In Equation (6), the singleton orbits $G_{2l}\alpha_l^{(2l)} = \{-1\}$ and $G_{2l}\alpha_{2l}^{(2l)} = \{1\}$ each have cardinality $1$, whereas the formula in line 692 uses $\frac{1}{2}\phi(2) = \frac{1}{2}\phi(1) = \frac{1}{2}$, undercounting $X_l = m_l + m_{2l}$ by a factor of $2$: it claims
     $$\frac{1}{2} \sum_{d' \in D(l)} \phi(l/d') X_{d'} = n$$
     when the true formula is $X_l + \frac{1}{2}\sum_{d' \in D(l)\setminus\{l\}} \phi(l/d') X_{d'} = n$.
   - In Equation (7), the squares of $\{-1\}$ and $\{1\}$ sum to $1$, whereas Corollary 4.9's formula $\frac{1}{4}(\mu(l/d') + \phi(l/d'))$ gives $\frac{1}{4}(\mu(1) + \phi(1)) = \frac{1}{2}$ at $d' = l$, undercounting $X_l$ by a factor of $2$: it claims
     $$\frac{1}{4} \sum_{d' \in D(l)} (\mu(l/d') + \phi(l/d')) X_{d'} = S^2(\operatorname{Spec}(T))$$
     when the true formula is $X_l + \frac{1}{4}\sum_{d' \in D(l)\setminus\{l\}} (\mu(l/d') + \phi(l/d')) X_{d'} = S^2(\operatorname{Spec}(T))$.
   - Subtracting twice the true vertex equation from $4k$ times the true second-moment equation gives RHS $-4(k-1)X_l$ rather than $-2(k-1)X_l$ (line 756).

   **Explicit counterexample (`C_6`, $k = 2$, $l = 3$)**:
   On $G = C_6$, $|V| = 6$, $\operatorname{tr}(T^2) = 6 / 2 = 3$, $\operatorname{Spec}(T) = \{1^1, (1/2)^2, (-1/2)^2, (-1)^1\}$, so $X_1 = 2 + 2 = 4$ and $X_3 = 1 + 1 = 2$.
   - Naive Equation (6) yields $\frac{1}{2}(\phi(3) \cdot 4 + \phi(1) \cdot 2) = \frac{1}{2}(8 + 2) = 5 \neq 6 = |V|$.
   - Naive Equation (7) yields $\frac{1}{4}((\mu(3)+\phi(3)) \cdot 4 + (\mu(1)+\phi(1)) \cdot 2) = \frac{1}{4}(4 + 4) = 2 \neq 3 = \operatorname{tr}(T^2)$.

   Because the sign $-4(k-1)X_l < 0$ is still strictly negative for $k \ge 2$ and $X_l \ge 1$, the remainder of the proof and Theorem 4.10 itself are unaffected.
3. **Lean 4 counterexample and formalization**:
   - `SimpleGraph.not_naive_card_orbit_formula_cycleGraph_six` in `Papers/arxiv_2307_13227/Witnesses.lean`
   - `SimpleGraph.not_naive_second_moment_orbit_formula_cycleGraph_six` in `Papers/arxiv_2307_13227/Witnesses.lean`
4. **Sharp amended theorems**:
   - `SimpleGraph.card_two_mul_eq_sum_totient_orbit`, `SimpleGraph.four_mul_trace_symNormAdjMatrix_sq_eq`, and `SimpleGraph.sum_orbit_balance_of_regular_of_isGroverPeriodicWith_two_mul` in `Papers/arxiv_2307_13227/MainTheorem.lean`, which separate the boundary divisor $d' = l$ cleanly from `l.divisors.erase l` and recover the exact coefficients (`2 * X_l`, `4 * X_l`, and `-4 * (k - 1) * X_l`).

---

### Note 4: Kronecker blow-up $G \otimes J_t$ in Section 5 requires $t \ge 1$

1. **Source location**: `main.tex`, Section 5, lines 836–839.
2. **Counterexample explanation**:
   The text states that if $G$ is $4s$-periodic then $G \otimes J_t$ is $4s$-periodic and that "$C_{4s} \otimes J_t$ is a $4s$-periodic regular graph for any $t$". In combinatorics, a matrix $J_t$ of size $t$ implicitly assumes $t \ge 1$; under $0$-based $\mathbb{N}$ (`Fin 0`), `G.comap (Prod.fst : V × Fin 0 → V)` has empty vertex set and empty dart set, so $U(G \otimes J_0) = I_0$ has minimal period $1 \neq 4s$.
3. **Lean 4 counterexample and formalization**:
   - `SimpleGraph.not_isGroverPeriodicWith_four_mul_comap_fst_zero` in `Papers/arxiv_2307_13227/KroneckerBlowUp.lean`
4. **Sharp amended theorems**:
   - `SimpleGraph.IsGroverPeriodicWith.comap_fst_four_mul` and `SimpleGraph.isGroverPeriodicWith_cycleGraph_four_mul_comap_fst` in `Papers/arxiv_2307_13227/KroneckerBlowUp.lean`, adding `1 ≤ t` (and `1 ≤ s`).
   (Separately, line 841 notes that every $4$-periodic graph is complete bipartite; for completeness, `Witnesses.lean` formalizes the converse for $|V| + |W| \ge 3$ in `SimpleGraph.isGroverPeriodicWith_completeBipartiteGraph_four` and records that $K_{1,1} \cong K_2$ has period $2$ in `SimpleGraph.not_isGroverPeriodicWith_four_completeBipartiteGraph_fin_one`.)

## Source & Attribution

- **Title**: *Regular graphs to induce even periodic Grover walks*
- **Author(s)**: Sho Kubota, Hiroto Sekido, Kiyoto Yoshino
- **Copyright**: Copyright © 2023 Sho Kubota, Hiroto Sekido, Kiyoto Yoshino (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.13227 (`arXiv:2307.13227v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture Overview

### Reusable Foundations (`PaperLib/`)

General spectral graph theory and cyclotomic Galois-orbit infrastructure in `PaperLib/` with companion `.tex` expositions:

| Lean Module | `.tex` Source | Mathematical Scope |
|:--- |:--- |:--- |
| `PaperLib/NumberTheory/Cyclotomic/CosineOrbits.lean` | `PaperLib/NumberTheory/Cyclotomic` (Cyclotomic Cosine Orbits) | Cyclotomic cosines `Complex.cyclotomicCos`, Galois orbits `Complex.cyclotomicGalOrbit`, rational polynomial root-multiplicity invariance, divisor reductions, disjointness, $2$-to-$1$ real projection, Ramanujan/Möbius sums, cosine square sums |
| `PaperLib/Combinatorics/SpectralGraph/GroverWalk.lean` | `PaperLib/Combinatorics/SpectralGraph/GroverWalk` | Symmetric normalized adjacency matrix `SimpleGraph.symNormAdjMatrix`, dart incidence/reversal, Grover evolution matrix `SimpleGraph.groverMatrix`, unitarity, minimal period `SimpleGraph.IsGroverPeriodicWith`, regular handshaking trace, exact $C_n$ minimal periodicity |
| `PaperLib/Combinatorics/SpectralGraph/GroverSpectrum.lean` | `PaperLib/Combinatorics/SpectralGraph/GroverSpectrum` | Grover orbital lift `SimpleGraph.groverOrbitMultiset`, Higuchi–Konno–Sato–Segawa Spectral Mapping Theorem (`roots_charpoly_groverMatrix_of_degree_pos`, `Connected.roots_charpoly_groverMatrix`), cosine spectrum decomposition under $U^{2l}=I$ |

### Paper Modules (`Papers/arxiv_2307_13227/`)

| Module | Mathematical Content |
|:--- |:--- |
| `Papers/arxiv_2307_13227/CyclotomicLemmas.lean` | Paper notation (`Complex.finsetPowSum`, `Complex.finsetSum`, `Nat.posDivisors`) and Section 4 cyclotomic Galois-orbit lemmas (Lemmas 4.1–4.8 and Corollary 4.9) |
| `Papers/arxiv_2307_13227/Preliminaries.lean` | Section 2 trace/handshaking formulas (Equation (1), Lemma 2.5), Theorem 2.2 and Lemma 2.5 counterexamples on $K_1$, small-graph/degree-0/1 classifications, cosine spectrum decomposition (Lemma 2.3), Galois & bipartite spectral symmetry, $2$-regular cycle bridge |
| `Papers/arxiv_2307_13227/PeriodSix.lean` | Section 3 classification (under standard Lean axioms) of $6$-periodic connected regular graphs (`cycleGraph 6`) via eigenvalue integrality and quadratic Diophantine trace bounds |
| `Papers/arxiv_2307_13227/MainTheorem.lean` | Section 4 orbit-count, second-moment, and orbit-balance equations (repaired Equations (6), (7)), smallest-prime-factor equivalence (Equations (8) ↔ (9)), main classification theorem (Theorem 1.1 / Theorem 4.10), non-$3$-divisible corollary, Question 4.11 predicate `SimpleGraph.ExistsTwoMulPeriodicCubicGraph` |
| `Papers/arxiv_2307_13227/Witnesses.lean` | Concrete benchmarks ($C_6$, $C_{10}$, $K_{3,3}$, `minFac` thresholds), Note 3 refutations on $C_6$ (`5 ≠ 6`, `2 ≠ 3`), complete bipartite $4$-periodicity ($K_{1,1}$ vs $|V|+|W| \ge 3$), disjoint-union periodicity (`G ⊕g H`), hypothesis-sharpness counterexamples ($P_4$, $K_2$, $K_3$, $K_{1,2}$, $C_6 \oplusg C_6$, $C_{10} \oplusg C_{10}$) |
| `Papers/arxiv_2307_13227/KroneckerBlowUp.lean` | Section 5 Kronecker blow-up $G \otimes J_t$ (`G.comap (Prod.fst : V × Fin t → V)`), spectral lifting, $4s$-periodicity preservation (`1 ≤ s`, `1 ≤ t`), $t = 0$ sharpness refutation, $C_{4s} \otimes J_t$ family and $C_8 \otimes J_2$ non-cycle witness |
| `Papers/arxiv_2307_13227/` | Root umbrella re-exporting all six paper modules |

---

## Source-to-Lean Correspondence

| `main.tex` Item (Lines) | Primary Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| Theorem 1.1 (142–149) & Theorem 4.10 (665–674) | `SimpleGraph.Connected.iso_cycleGraph_or_three_regular_of_isGroverPeriodicWith_two_mul` | `MainTheorem.lean` |
| Remark ($3 \nmid l \implies G \simeq C_{2l}$, 150–151, 824–825) | `SimpleGraph.Connected.nonempty_iso_cycleGraph_of_isGroverPeriodicWith_two_mul_of_not_three_dvd` | `MainTheorem.lean` |
| Matrices $A, T$, Walk $U$, Periodicity (180–225) | `SimpleGraph.adjMatrix`, `symNormAdjMatrix`, `groverMatrix`, `IsGroverPeriodic`, `IsGroverPeriodicWith` | `GroverWalk.lean` |
| Equation (1) ($\operatorname{tr} T = 0$, 198) | `SimpleGraph.trace_symNormAdjMatrix`, `SimpleGraph.sum_roots_charpoly_symNormAdjMatrix_eq_zero` | `GroverWalk.lean`, `Preliminaries.lean` |
| Theorem 2.1 (226–229) | `SimpleGraph.isGroverPeriodic_iff_exists_forall_roots_pow_eq_one`, `groverMatrix_pow_eq_one_iff_forall_roots` | `GroverWalk.lean` |
| Theorem 2.2 (234–243) *(Note 1)* | `SimpleGraph.Connected.roots_charpoly_groverMatrix` (`2 ≤ |V|`); disproved at `|V| = 1` by `not_smt_bot_fin_one` | `GroverSpectrum.lean`, `Preliminaries.lean` |
| Lemma 2.3 (245–257) | `SimpleGraph.Connected.exists_cosine_spectrum_of_isGroverPeriodicWith` | `Preliminaries.lean` |
| Definition 2.4 (267–274) | `Complex.finsetPowSum`, `Complex.finsetSum` | `CyclotomicLemmas.lean` |
| Lemma 2.5 (Equation (2), 286–292) *(Note 2)* | `SimpleGraph.trace_symNormAdjMatrix_sq_of_regular`, `mul_trace_symNormAdjMatrix_sq_of_regular` (`0 < k`); disproved at `k = 0` by `not_mul_trace_symNormAdjMatrix_sq_bot_fin_one` | `GroverWalk.lean`, `Preliminaries.lean` |
| Lemma 2.6 ($C_n$ is $n$-periodic, 297–301) | `SimpleGraph.isGroverPeriodicWith_cycleGraph`, `isGroverPeriodicWith_cycleGraph_of_pos`, `Connected.isGroverPeriodicWith_of_isRegularOfDegree_two` | `GroverWalk.lean`, `Preliminaries.lean` |
| Theorem 3.1 (Section 3, 315–317) | `SimpleGraph.Connected.nonempty_iso_cycleGraph_six_of_isRegular_of_isGroverPeriodicWith_six` | `PeriodSix.lean` |
| Lemma 4.1 (410–416) & Galois group (429) | `Complex.exists_cyclotomicAut_eq_iff_minpoly_eq`, `Complex.cyclotomicGal_eq_range_cyclotomicSubfieldAut` | `CyclotomicLemmas.lean` |
| Lemma 4.2 (462–474) | `Complex.cyclotomicGalOrbit_dvd_eq` | `CyclotomicLemmas.lean` |
| Equation (3) (489–492) | `Nat.totient_two_mul_of_odd` (Mathlib) | `CyclotomicLemmas.lean` |
| Lemma 4.3 (494–507) | `Complex.re_eq_add_inv_div_two_of_mem_cyclotomicGalOrbit_zeta`, `card_filter_cyclotomicGalOrbit_zeta_re_eq_two`, `card_cyclotomicGalOrbit_cos_dvd_eq_totient_div_two` | `CyclotomicLemmas.lean` |
| Definition 4.4 ($D(n)$, 549–554) & Lemma 4.5 (557–560) | `Nat.posDivisors`, `Complex.disjoint_cyclotomicGalOrbit_zeta_pow_of_mem_posDivisors`, `disjoint_cyclotomicGalOrbit_cos_of_mem_posDivisors` | `CyclotomicLemmas.lean` |
| Lemma 4.6 (581–586) | `Complex.finsetSum_cyclotomicGalOrbit_zeta` | `CyclotomicLemmas.lean` |
| Lemma 4.7 (591–601) | `Complex.finsetSum_cyclotomicGalOrbit_zeta_sq_of_odd`, `finsetSum_cyclotomicGalOrbit_zeta_sq_of_even` | `CyclotomicLemmas.lean` |
| Lemma 4.8 (621–626) | `Complex.finsetPowSum_cyclotomicGalOrbit_zeta_zpow_neg` | `CyclotomicLemmas.lean` |
| Corollary 4.9 (635–640) | `Complex.finsetPowSum_cyclotomicGalOrbit_cos_two_mul_of_odd` | `CyclotomicLemmas.lean` |
| Equations (6) (710), (7) (745), orbit-balance (756) *(Note 3)* | `SimpleGraph.card_two_mul_eq_sum_totient_orbit`, `four_mul_trace_symNormAdjMatrix_sq_eq`, `sum_orbit_balance_of_regular_of_isGroverPeriodicWith_two_mul`; naive formulas refuted on $C_6$ by `not_naive_card_orbit_formula_cycleGraph_six`, `not_naive_second_moment_orbit_formula_cycleGraph_six` | `MainTheorem.lean`, `Witnesses.lean` |
| Equations (8) ↔ (9) (760–792) | `SimpleGraph.contraposition_iff_ge_minFac` | `MainTheorem.lean` |
| Question 4.11 (808–816) & $K_{3,3}$ remark (818–820) | `SimpleGraph.ExistsTwoMulPeriodicCubicGraph`, `completeBipartiteGraph_fin_three_witness`, `existsTwoMulPeriodicCubicGraph_two`, `not_existsTwoMulPeriodicCubicGraph_*` | `MainTheorem.lean`, `Witnesses.lean` |
| Section 5 Kronecker blow-up $G \otimes J_t$, $C_{4s} \otimes J_t$ (836–839) *(Note 4)* | `SimpleGraph.adjMatrix_comap_fst_eq_kronecker_allOnes`, `IsGroverPeriodicWith.comap_fst_four_mul` (`1 ≤ t`), `isGroverPeriodicWith_cycleGraph_four_mul_comap_fst`, `cycleGraph_eight_comap_fst_two_witness`; `t = 0` refuted by `not_isGroverPeriodicWith_four_mul_comap_fst_zero` | `KroneckerBlowUp.lean` |
| Section 5 $4$-periodic complete bipartite graphs (841) | `SimpleGraph.isGroverPeriodicWith_completeBipartiteGraph_four` (`3 ≤ |V| + |W|`); `K_{1,1}` has period $2$ (`not_isGroverPeriodicWith_four_completeBipartiteGraph_fin_one`) | `Witnesses.lean` |

---

## Benchmarks & Hypothesis-Sharpness Witnesses

Every key hypothesis of the main theorems is witnessed positively and shown sharp in Lean:

- **Intended-domain joint satisfiability**: `SimpleGraph.cycleGraph_six_spec_witness` ($C_6$, `k = 2, l = 3`), `SimpleGraph.cycleGraph_ten_witness` ($C_{10}$, `k = 2, l = 5, ¬ 3 ∣ 5`), `SimpleGraph.cycleGraph_eight_comap_fst_two_witness` ($C_8 \otimes J_2$, `k = 4, τ = 8`).
- **Sharpness counterexamples**:
  - Connectedness essential: `not_connected_sum_cycleGraph_six_witness` ($C_6 \oplusg C_6$) and `not_connected_sum_cycleGraph_ten_witness` ($C_{10} \oplusg C_{10}$).
  - Regularity essential: `not_regular_pathGraph_four_witness` ($P_4$ is $6$-periodic and non-regular) and `completeBipartiteGraph_fin_one_two_witness` ($K_{1,2}$ is $4$-periodic and non-regular).
  - `Odd l` essential: `completeBipartiteGraph_fin_three_witness` and `existsTwoMulPeriodicCubicGraph_two` ($K_{3,3}$ is connected, $3$-regular, and $4$-periodic).
  - Minimal periodicity (vs $U^{2l}=I$) essential: `cycleGraph_three_pow_six_sharpness` ($K_3$) and `cycleGraph_two_pow_two_mul_sharpness` ($K_2$).

---
