# Formalization of `arxiv-2303.05316`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Amol Sasane, *On a Banach algebra of entire functions with a weighted Hadamard multiplication* (`arXiv:2303.05316`, `6Entire_BA.tex`).

## Formalization Notes

Source: `6Entire_BA.tex` (`arXiv:2303.05316`, Amol Sasane, *On a Banach algebra of entire functions with a weighted Hadamard multiplication*).

Each note below records the exact compiled source location, a concrete counterexample, compiling Lean disproofs (all inside `namespace Papers.arxiv_2303_05316`), and the amended theorem proved under standard Lean axioms.

---

### Note 1 — Raw Taylor Coefficient Functional $\varphi_k$ Is Not a Unital Multiplicative Character

1. **Source location**: `6Entire_BA.tex` (`arXiv:2303.05316`), Section 5, lines 588–597:
   > For $k\in \mN_0$, let $\varphi_k$ denote the complex homomorphism given by $\varphi_k(f)=\widehat{f}(k)$ for all $f\in \calA(\bbp)$. From (R5) (p.~\pageref{11_3_2023_1509}), we know that $\varphi_k\in M(\calA(\bbp))$.
2. **Discrepancy & counterexample**: Under the weighted Hadamard product $(f \ast g)(z) = \sum_{n=0}^\infty \mathbf{p}(n) \widehat{f}(n)\widehat{g}(n) z^n$ and identity element $\varepsilon(z) = \sum_{n=0}^\infty \mathbf{p}(n)^{-1} z^n$, evaluating the unnormalized coefficient functional $\varphi_k(f) = \widehat{f}(k)$ at $\varepsilon$ yields $\varphi_k(\varepsilon) = \mathbf{p}(k)^{-1}$, and at $z^k \ast z^k$ yields $\varphi_k(z^k \ast z^k) = \mathbf{p}(k) \neq 1 = \varphi_k(z^k)\varphi_k(z^k)$ whenever $\mathbf{p}(k) \neq 1$ (for instance for $\mathbf{p}(n) = (n+2)!$, where $\mathbf{p}(k) \ge 2$ for every $k \in \mathbb{N}_0$, or for $\mathbf{p}_*(n) = n!$ at every $k \ge 2$). The multiplicative character with kernel $I_k = \{f \in \mathcal{A}(\mathbf{p}) : \widehat{f}(k) = 0\}$ is the weighted functional $\psi_k(f) := \mathbf{p}(k)\widehat{f}(k)$.
3. **Compiling Lean disproofs** (`Papers/arxiv_2303_05316/MaximalIdealSpace.lean`, inside `Papers.arxiv_2303_05316`):
   - `sourcePhi_one_ne_one_of_weight_ne_one` (`p.weight k ≠ 1 → sourcePhi p k 1 ≠ 1`)
   - `sourcePhi_not_mul_of_weight_ne_one` (`p.weight k ≠ 1 → sourcePhi p k (monomial k 1 * monomial k 1) ≠ sourcePhi p k (monomial k 1) * sourcePhi p k (monomial k 1)`)
   - `sourcePhi_shiftedFactorial_ne_one`, `sourcePhi_shiftedFactorial_ne_mul` (unconditional counterexamples on `shiftedFactorialWeight`).
4. **Amended theorems** (`Papers/arxiv_2303_05316/MaximalIdealSpace.lean`):
   - `charAt` (element of `WeakDual.characterSpace ℂ (𝒜 p)` given by $\psi_k(f) = \mathbf{p}(k)\widehat{f}(k)$), `ker_charAt_eq_fixedIdeal`, `hasCoronaProperty_charAt`, `tendsto_charAt_iff`, `isEmbedding_charAt`, `exists_character_notMem_range_charAt`.

---

### Note 2 — Connectedness of $M(\mathcal{A}(\mathbf{p}))$ When $\mathbf{p}(n) \neq 1$ Does Not Hold

1. **Source location**: `6Entire_BA.tex` (`arXiv:2303.05316`), Section 5, Corollary (lines 650–655):
   > **Corollary.** If $\bbp(n)\neq 1$ for all $n\in \mN_0,$ then $M(\calA(\bbp))$ is connected.
2. **Discrepancy & counterexample**: The proof relies on Note 1, writing $1 = \mathbf{1}_E(\varphi_n) = \widehat{f}(n) \in \{0, \mathbf{p}(n)^{-1}\}$ to deduce $\mathbf{p}(n) = 1$. With the multiplicative character $\psi_n(f) = \mathbf{p}(n)\widehat{f}(n)$, every nontrivial idempotent $e_S(z) = \sum_{n \in S} \mathbf{p}(n)^{-1} z^n$ satisfies $\widehat{e_S}(\psi_n) = \mathbf{1}_S(n) \in \{0, 1\}$ for every weight $\mathbf{p}$ regardless of whether $\mathbf{p}(n) = 1$. Consequently, the Gelfand transform $\widehat{e_S} : M(\mathcal{A}(\mathbf{p})) \to \{0, 1\} \subset \mathbb{C}$ yields a nontrivial clopen partition of $M(\mathcal{A}(\mathbf{p}))$ (for example with $S = 2\mathbb{N}_0$, $\psi_0 \in \{\widehat{e_S} = 1\}$ and $\psi_1 \in \{\widehat{e_S} = 0\}$). Thus $M(\mathcal{A}(\mathbf{p}))$ is disconnected for every weight $\mathbf{p}$ (in particular for $\mathbf{p}(n) = (n+2)!$, where $\mathbf{p}(n) \neq 1$ for all $n$), and in fact totally separated and totally disconnected.
3. **Compiling Lean disproofs** (`Papers/arxiv_2303_05316/MaximalIdealSpace.lean`, inside `Papers.arxiv_2303_05316`):
   - `not_connectedSpace_characterSpace` (`∀ p : EntireWeight, ¬ ConnectedSpace (WeakDual.characterSpace ℂ (𝒜 p))`)
   - `not_connectedSpace_characterSpace_shiftedFactorial`
   - `exists_weight_ne_one_not_connectedSpace_characterSpace` (`∃ p : EntireWeight, (∀ n, p.weight n ≠ 1) ∧ ¬ ConnectedSpace (WeakDual.characterSpace ℂ (𝒜 p))`).
4. **Repaired topological theorems** (`Papers/arxiv_2303_05316/MaximalIdealSpace.lean`):
   - `totallySeparatedSpace_characterSpace`
   - `totallyDisconnectedSpace_characterSpace`
   - `not_contractibleSpace_characterSpace`.

---

### Note 3 — Omitted Nonemptiness Hypothesis in Proposition 8.2 (Gillman–Jerison)

1. **Source location**: `6Entire_BA.tex` (`arXiv:2303.05316`), Section 8, Proposition (`\label{thm_GilmanJerison}`, lines 868–875):
   > **Proposition.** If $J$ is an ideal in a ring $R,$ and $M$ is a set that is closed under multiplication and $M\cap J=\emptyset$, then there exists an ideal $P$ such that $J\subset P$ and $P\cap M=\emptyset,$ and $P$ maximal with respect to these properties. Moreover, such an ideal $P$ is necessarily prime.
2. **Discrepancy & counterexample**: While Gillman–Jerison (§0.16) assumes commutativity and nonemptiness of $M$ (and the paper later verifies nonemptiness when applying this proposition at line 929), the stated proposition omits `M.Nonempty` (as well as commutativity of $R$, which is the standing setting of Section 8). In $R = \mathbb{Z}$, taking $J = \bot = (0)$ and $M = \emptyset$, the set $M$ is vacuously multiplicatively closed (`∀ a ∈ ∅, ∀ b ∈ ∅, a * b ∈ ∅`) and disjoint from $J$, yet the unique maximal ideal containing $J$ and disjoint from $\emptyset$ is $P = \top = \mathbb{Z}$, which is not prime.
3. **Compiling Lean disproofs** (`Papers/arxiv_2303_05316/IdealsAndDim.lean`, inside `Papers.arxiv_2303_05316`):
   - `maximal_ideal_disjoint_empty_not_isPrime`
   - `exists_ideal_disjoint_empty_maximal_not_isPrime`.
4. **Amended theorems** (`Papers/arxiv_2303_05316/IdealsAndDim.lean`):
   - `isPrime_of_maximal_disjoint`
   - `exists_maximal_disjoint_isPrime` (requiring `[CommRing R]` and `hM_ne : M.Nonempty`).

---

### Note 4 (Proof-Level) — Multiplicative Closure and Prime-Disjointness of $M_n$ in the Proof of Theorem 8.3

1. **Source location**: `6Entire_BA.tex` (`arXiv:2303.05316`), Section 8, proof of Theorem (`\label{theorem_Krull}`, lines 918–995):
   Defines $M_n := \{f \in \mathcal{A}(\mathbf{p}) : \sup_{k \in \mathbb{N}} m(f, a_k) / k^n < \infty\}$ (for $a_k = 2^k$, $k \in \mathbb{N} = \{1, 2, \dots\}$), asserts that $M_n$ is multiplicatively closed by `(P2)`, forms prime ideals $P_{N+1} \supseteq I_{N+1}$ disjoint from $M_{N+1}$, and claims $(I_N + P_{N+1}) \cap M_N = \emptyset$.
2. **Discrepancy & counterexample**:
   - Property `(P2)` yields only the lower bound $m(f \ast g, k) \ge \max\{m(f, k), m(g, k)\}$, which preserves lower bounds ($I_n$) rather than upper bounds ($M_n$).
   - Because $\mathcal{A}(\mathbf{p})$ has zero divisors (unlike $H^\infty$ in von Renteln's argument), taking $S = \{2^k : k \ge 1\}$ and $e_S = \sum_{m \in S} \mathbf{p}(m)^{-1} z^m$ gives $m(e_S, 2^k) = 0$ and $m(\varepsilon - e_S, 2^k) = 1$ for all $k \ge 1$, so $e_S, \varepsilon - e_S \in M_n$, whereas $e_S \ast (\varepsilon - e_S) = 0 \notin M_n$ (since $m(0, 2^k) = \infty$). Hence $M_n$ is not multiplicatively closed.
   - For the same reason, no prime ideal $P$ of $\mathcal{A}(\mathbf{p})$ is disjoint from $M_n$ (as $0 = e_S \ast (\varepsilon - e_S) \in P$ forces $e_S \in P$ or $\varepsilon - e_S \in P$).
   - Moreover, $f_n \in I_n$ is idempotent ($f_n \ast (\varepsilon - f_n) = 0$), so $I_n + P = \mathcal{A}(\mathbf{p})$ for every prime ideal $P$ with $f_n \notin P$.
3. **Compiling Lean disproofs** (`Papers/arxiv_2303_05316/IdealsAndDim.lean`, inside `Papers.arxiv_2303_05316`):
   - `EntireHadamardAlgebra.exists_mul_notMem_dyadicOrderSet`
   - `EntireHadamardAlgebra.not_disjoint_isPrime_dyadicOrderSet`
   - `EntireHadamardAlgebra.isIdempotentElem_dyadicFn`
   - `EntireHadamardAlgebra.dyadicOrderIdeal_sup_eq_top_of_notMem`.
4. **Repaired proof & theorem** (`Papers/arxiv_2303_05316/IdealsAndDim.lean`):
   - The conclusion of Theorem 8.3 (`EntireHadamardAlgebra.ringKrullDim_eq_top`, i.e. `ringKrullDim (𝒜 p) = ⊤`) holds unconditionally and is proved under standard Lean axioms via `finiteSupportIdeal`, the everywhere-nonzero super-exponential elements `superExpFn`, and `exists_maximal_disjoint_isPrime` applied to `Submonoid.powers (superExpFn p m)`.

## Source & Attribution

- **Title**: *On a Banach algebra of entire functions with a weighted Hadamard multiplication*
- **Author(s)**: Amol Sasane
- **Copyright**: Copyright © 2024 Amol Sasane (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.05316 (`arXiv:2303.05316v2`); DOI: https://doi.org/10.1016/j.jmaa.2023.128000; Journal of Mathematical Analysis and Applications (Rank #118)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- All declarations live in `namespace Papers.arxiv_2303_05316`, with all cited Banach-algebra, topological, homological, and matrix-logarithm ingredients (including Milnor §7, Čech and sheaf cohomology vanishing on totally disconnected compact Hausdorff spaces, and uniform matrix logarithms in $\mathrm{GL}_n(\mathcal{A}(\mathbf{p}))$) formalized directly.

## Module Structure & Source Coverage

Umbrella target: `'Papers.arxiv_2303_05316'` (`Papers/arxiv_2303_05316/`).

| Module | Sections | Key Formalized Results (inside `Papers.arxiv_2303_05316`) |
|:--- |:--- |:--- |
| `Basic.lean` | Sec. 1 | `EntireWeight`, `EntireHadamardAlgebra` (`𝒜 p`), `(R1)`–`(R5)`, `instIsBezout`, `jacobson_eq_bot`, `not_finite_module` |
| `StableRank.lean` | Secs. 2–4 | `topologicalStableRank_eq_one` (under `PiLp 2`), `bassStableRank_eq_one` (via `tsr` and direct), `instIsHermiteRing`, `IsProjectiveFreeRing`, `not_isProjectiveFreeRing` |
| `MaximalIdealSpace.lean` | Sec. 5, Rem. 4.3, Line 736 | `isIdempotentElem_iff_coeff`, `corona_bezout_iff`, Note 1–2 disproofs, `charAt`, `hasCoronaProperty_charAt`, `isEmbedding_charAt`, `subseqIdeal`, `totallyDisconnectedSpace_characterSpace`, `not_contractibleSpace_characterSpace`, `isZero_cechCohomology_one_characterSpace`, `subsingleton_sheafCohomology_one_characterSpace` |
| `Exponential.lean` | Sec. 6 | `norm_apply_le_one_mul_norm`, `tendstoLocallyUniformly_of_tendsto`, `coeff_exp`, `range_exp_eq_isUnit` |
| `CoronaMatrix.lean` | Sec. 7 | `exists_mulVec_eq_norm_le`, `exists_mulVec_eq_iff`, `exists_mul_col_eq_iff` |
| `IdealsAndDim.lean` | Secs. 8–10 | `indexOrder`, `(P1)`–`(P2)`, Note 3 & Thm 8.3 proof-formalization note disproofs, `exists_maximal_disjoint_isPrime`, `ringKrullDim_eq_top`, `not_isNoetherianRing`, `not_isArtinianRing`, `not_isDomain`, `isCoherentRing_iff_exists_exact_seq`, `instIsCoherentRing` |
| `ElementarySubgroup.lean` | Sec. 11 (Prop. 11.1) | `elementarySubgroup`, `isOpen_elementarySubgroup`, `mem_elementarySubgroup_iff_joined_one`, `mem_elementarySubgroup_iff_joined_one_complex` |
| `SpecialLinear.lean` | Sec. 11 (Lem. 11.2–Thm. 11.5) | `PiLp2Operator`, `iSup_weight_mul_l2_opNorm_coeffMatrix_le`, `l2_opNorm_eval_le`, `exists_exp_eq_of_isUnit_matrix`, `elementarySubgroup_eq_top` |
