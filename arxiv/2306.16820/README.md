# Formalization of arXiv:2306.16820

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Every formalizable statement of a theorem, lemma, problem, or remark in `arXiv:2306.16820`
(`main.tex`: Problem 1.1, Qu's divergence theorem, Chen's
logarithmic bound, Theorem 1.1, Remark 1.1, Yang--Qu's multiplicative-dependence necessity on
`Ψ_k ∩ Ψ_ℓ`, and Lemma 2.2) holds verbatim as stated with zero added hypotheses.

### Proof-Internal WLOG Reduction (`arXiv:2306.16820`, `main.tex:180-192`)

1. **Source location**: `arXiv:2306.16820` (`main.tex`,
   Section 2, *Proofs*, inside the proof of Theorem 1.1, lines 180--192):
   > "Without loss of generality, we can assume that $i_0=0$, otherwise one can consider
   > $\widetilde{A}=A\setminus[0,t_{i_0})$ instead of $A$ (this can be seen from the proofs below).
   > Let $T=4(t_{a+2}-t_0).$ ... We will prove that
   > $r_{1,k}(A,n)\ge \frac{n}{k^5 t_a (k^g+2)}-(k^g+1)$ ... Since
   > $r_{1,k}(A,n)=r_{1,k}(\mathbb{N}\setminus A,n)$ for all sufficiently large $n$, we can also
   > assume, without loss of generality, that $[k^s t_\ell, k^s t_{\ell+1}) \subseteq A$."

2. **Discrepancy explanation**: For any integer $k \ge 2$, any balanced set $A \in \Psi_k$ with
   alternating half-open block decomposition $A = \bigcup_{i=0}^\infty [t_{2i}, t_{2i+1})$
   ($0 \le t_0 < t_1 < \cdots$), and any odd integer $a \ge 1$, the dilation relation
   $t_{i+a} = k t_i$ does not hold starting at $i_0 = 0$: if $t_{i+a} = k t_i$ held for all
   $i \ge 0$, then $t_0 < t_a = k t_0$ would imply $t_0 \ge 1$, so $[0, t_0) \subseteq
   \mathbb{N} \setminus A$, while step-$a$ dilation from $t_0$ gives opposite membership signs
   $\varepsilon_A(km) + \varepsilon_A(m) = 0$ for every $m \ge t_0$. By step-$k$ telescoping,
   $2\bigl(r_{1,k}(A, k(t_0 - 1 + s)) - r_{1,k}(\mathbb{N} \setminus A, k(t_0 - 1 + s))\bigr)$ is
   constant in $s \ge 0$ and at most $-2 < 0$ at $s = 0$, contradicting $A \in \Psi_k$. Because
   elements $a_1 \in [0, t_{i_0})$ pair with arbitrarily large $a_2$ in $n = a_1 + k a_2$,
   replacing $A$ by the truncated set $\widetilde{A} = A \setminus [0, t_{i_0})$ likewise alters
   $r_{1,k}(\cdot, n) - r_{1,k}(\mathbb{N} \setminus \cdot, n)$ at arbitrarily large multiples of
   $k$, so $\widetilde{A} \notin \Psi_k$ for every threshold $i_0 \in \mathbb{N}$ where
   $t_{i+a} = k t_i$ holds for $i \ge i_0$ (both even and odd $i_0$), and line 192 cannot be
   applied to $\widetilde{A}$ directly.

3. **Compiling Lean counterexamples** (`Papers/arxiv_2306_16820/BlockLowerBound.lean` and
   `Papers/arxiv_2306_16820/CorrectOrder.lean`):
   - `Papers.arxiv_2306_16820.canonicalEqualWeightedRep_two_wlog_counterexample`: concrete
     parameter-free counterexample on $k = 2$, $A_2 = \mathrm{Set.canonicalEqualWeightedRep}\ 2 \in
     \Psi_2$, and $t = \mathrm{canonicalWeightedBlock}\ 2 = (0, 1, 3, 6, 12, \dots)$ ($a = 1$,
     $i_0 = 2$), proving jointly under standard Lean axioms that $A_2 \in \Psi_2$, $t$ is strictly
     increasing with $A_2 = \bigcup_{i=0}^\infty [t_{2i}, t_{2i+1})$, $t_{i+1} = 2 t_i$ holds for
     all $i \ge 2$, $t_{i+1} = 2 t_i$ fails globally from $i = 0$, and $A_2 \setminus [0, t_{i_0})
     \notin \Psi_2$ for every $i_0 \ge 2$.
   - `Papers.arxiv_2306_16820.not_forall_block_mul_of_mem_equalWeightedRepSet` and
     `Papers.arxiv_2306_16820.diff_Ico_zero_notMem_equalWeightedRepSet_of_eventually_block_mul`:
     establish `¬ ∀ i : ℕ, t (i + a) = k * t i` for every $A \in \Psi_k$ and
     `A \ Set.Ico 0 (t i₀) ∉ Set.equalWeightedRepSet k` for every threshold $i_0 \in \mathbb{N}$
     ($k \ge 2$, odd $a$).

4. **Amended intermediate bound**: Leaving $A \in \Psi_k$ unchanged and shifting the block-index
   origin to an even index $\ge i_0$ ($u_j = t_{i_0 + j}$ when $i_0$ is even, or
   $u_j = t_{2 i_0 + j}$ for arbitrary $i_0$) preserves every estimate in Cases I--III
   (`main.tex:198-247`), yielding the explicit eventual linear lower bounds
   `Papers.arxiv_2306_16820.eventually_weightedRepCount_ge_linear_of_even_block_mul`
   (`4 * (t (i₀ + a + 2) - t i₀) < k ^ g` implies
   `(n : ℝ) / (k ^ 5 * t (i₀ + a) * (k ^ g + 2)) - (k ^ g + 1) ≤ A.weightedRepCount 1 k n`) and
   `Papers.arxiv_2306_16820.eventually_weightedRepCount_ge_linear_of_eventually_block_mul`
   (`4 * (t (2 * i₀ + a + 2) - t (2 * i₀)) < k ^ g` implies
   `(n : ℝ) / (k ^ 5 * t (2 * i₀ + a) * (k ^ g + 2)) - (k ^ g + 1) ≤ A.weightedRepCount 1 k n`),
   from which Theorem 1.1
   (`Papers.arxiv_2306_16820.pos_liminf_weightedRepCount_one_left_div_of_mem_equalWeightedRepSet`)
   follows as stated.

## Source & Attribution

- **Title**: *Correct order on some certain weighted representation functions*
- **Author(s)**: Shi--Qiang Chen, Yuchen Ding, Xiaodong Lü, Yuhan Zhang
- **Copyright**: Copyright © 2024 Shi--Qiang Chen, Yuchen Ding, Xiaodong Lü, Yuhan Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.16820 (`arXiv:2306.16820v2`); DOI: https://doi.org/10.5802/crmath.573; *Comptes Rendus. Mathématique* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` form an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Section-to-Module Mapping & Main Results

- **Umbrella module**: `Papers.arxiv_2306_16820` (`Papers/arxiv_2306_16820/`)

1. **`PaperLib.Combinatorics.Additive.WeightedRepresentation` (reusable additive-combinatorial infrastructure)**:
   - Sárközy--Sós self-representation counts (`Set.strictSumRepCount`, `Set.weakSumRepCount`) and diagonal parity identities bridging to `Set.sumRepCount`.
   - Yang--Chen weighted representation counts (`Set.weightedRepCount`), injective pair-counting lower bound (`Set.card_le_weightedRepCount_of_injOn`), universal upper bound `r_{1, k}(A, n) ≤ n / k + 1`, boundedness of `r_{1, k}(A, n) / n` on `[0, 2]`, sharp upper limit `limsup_{n → ∞} r_{1, k}(A, n) / n ≤ 1 / k` (`Set.limsup_weightedRepCount_one_left_div_le`), and eventual linear lower-bound criterion for `0 < liminf_{n → ∞} r_{1, k}(A, n) / n`.
   - Balanced partitions (`Set.IsBalancedWeightedRep`), the Yang--Chen class `Ψ_k` (`Set.equalWeightedRepSet`), signed membership indicator (`Set.memSign`), step-`k` convolution telescoping, eventual base-`k` complementation, Sárközy's `Ψ₁ = ∅` obstruction, infiniteness and co-infiniteness for `k ≥ 2`, and the constructive witness `Set.canonicalEqualWeightedRep k ∈ Ψ_k` (`k ≥ 2`).
   - Existence and uniqueness of alternating half-open block decompositions `A = ⋃ i, [t (2 * i), t (2 * i + 1))` and Qu's dilation-shift theorem (`Set.exists_odd_shift_eq_mul_of_mem_equalWeightedRepSet`, Lemma 2.2, `main.tex` lines 175--177).

2. **`Papers.arxiv_2306_16820.BlockLowerBound` (Section 2, `main.tex` lines 179--248)**:
   - Odd power threshold existence (`Papers.arxiv_2306_16820.exists_odd_pow_gt`).
   - Pointwise three-case dilated-block lower bound `k ^ (s - 5) - n % (k ^ g + 1) ≤ A.weightedRepCount 1 k n` (`Papers.arxiv_2306_16820.pow_sub_five_sub_mod_le_weightedRepCount`) across Cases I, II, and III of Section 2.
   - Obstructions under standard Lean axioms ruling out `i₀ = 0` dilation and prefix truncation `A \ [0, t_{i₀})` in `Ψ_k` (`Papers.arxiv_2306_16820.not_forall_block_mul_of_mem_equalWeightedRepSet`, `Papers.arxiv_2306_16820.diff_Ico_zero_notMem_equalWeightedRepSet_of_even_block_mul`, `Papers.arxiv_2306_16820.diff_Ico_zero_notMem_equalWeightedRepSet_of_eventually_block_mul`), alongside explicit eventual linear lower bounds via shifted block-index sequences (`Papers.arxiv_2306_16820.eventually_weightedRepCount_ge_linear_of_even_block_mul`, `Papers.arxiv_2306_16820.eventually_weightedRepCount_ge_linear_of_eventually_block_mul`).

3. **`Papers.arxiv_2306_16820.CanonicalBenchmark` (Abstract line 123, Section 1 lines 144--148 & 162--167)**:
   - Complementary pair disjointness (`Papers.arxiv_2306_16820.weightedRepCount_one_left_add_compl_le`), eventual balanced upper bound `r_{1, k}(A, n) ≤ n / k` in `ℕ` and `ℝ`, and sharpened upper limit `limsup_{n → ∞} r_{1, k}(A, n) / n ≤ 1 / (2 * k)`.
   - Multiplicative-dependence necessity `k ^ b = ℓ ^ a` (`Odd a`, `Odd b`) for `A ∈ Ψ_k ∩ Ψ_ℓ` (`Papers.arxiv_2306_16820.exists_odd_pow_eq_of_mem_inter_equalWeightedRepSet`, `Papers.arxiv_2306_16820.disjoint_equalWeightedRepSet_of_forall_odd_pow_ne`).
   - Explicit block endpoint sequence `Papers.arxiv_2306_16820.canonicalWeightedBlock` of `Set.canonicalEqualWeightedRep k` (`0, 1, k ^ m * (k + 1)`), proving strict monotonicity, `t (i + 1) = k * t i` for `i ≥ 2`, and `Papers.arxiv_2306_16820.canonicalEqualWeightedRep_eq_iUnion_canonicalWeightedBlock`.

4. **`Papers.arxiv_2306_16820.CorrectOrder` (Abstract lines 118--123, Section 1 lines 150--167, Section 2 synthesis)**:
   - **Main Theorem (Theorem 1.1)**: `Papers.arxiv_2306_16820.pos_liminf_weightedRepCount_one_left_div_of_mem_equalWeightedRepSet` (`{k : ℕ} (hk : 2 ≤ k) {A : Set ℕ} (hA : A ∈ Set.equalWeightedRepSet k) : 0 < Filter.liminf (fun n : ℕ ↦ (A.weightedRepCount 1 k n : ℝ) / (n : ℝ)) Filter.atTop`).
   - Eventual linear lower bound (`Papers.arxiv_2306_16820.exists_pos_eventually_le_weightedRepCount_of_mem_equalWeightedRepSet`) and two-sided sharp order `0 < liminf ≤ limsup ≤ 1 / k` (`Papers.arxiv_2306_16820.correct_order_weightedRepCount_of_mem_equalWeightedRepSet`).
   - Chen's logarithmic bound (`Papers.arxiv_2306_16820.tendsto_weightedRepCount_div_log_atTop_of_mem_equalWeightedRepSet`, `Papers.arxiv_2306_16820.pos_liminf_ereal_weightedRepCount_div_log_of_mem_equalWeightedRepSet`) and Yang--Chen's divergence and eventual-positivity problem (Problem 1.1: `Papers.arxiv_2306_16820.tendsto_weightedRepCount_atTop_of_mem_equalWeightedRepSet`, `Papers.arxiv_2306_16820.eventually_one_le_weightedRepCount_of_mem_equalWeightedRepSet`, `Papers.arxiv_2306_16820.liminf_ereal_weightedRepCount_eq_top_of_mem_equalWeightedRepSet`).
   - Closed-form linear bound (`Papers.arxiv_2306_16820.eventually_canonicalEqualWeightedRep_weightedRepCount_ge_linear`), joint intended-domain non-vacuity witness (`Papers.arxiv_2306_16820.canonicalEqualWeightedRep_joint_correct_order`), and concrete `k = 2` WLOG counterexample (`Papers.arxiv_2306_16820.canonicalEqualWeightedRep_two_wlog_counterexample`).

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2306_16820
lake exe axioms --module Papers.arxiv_2306_16820
```
