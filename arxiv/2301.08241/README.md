# A Generic Quantum Wielandt's Inequality (`arXiv:2301.08241v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yifan Jia and Ángela Capel, *A generic quantum Wielandt's inequality*, `arXiv:2301.08241v3` (*Quantum* 8, 1331 (2024), DOI `10.22331/q-2024-05-02-1331`), including Appendix A (*About the Primitivity Index of a Generic Quantum Channel*, by Guillaume Aubrun and Jing Bai). All declarations are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2301_08241`.

## Source & Attribution

- **Title**: *A generic quantum Wielandt's inequality*
- **Author(s)**: Yifan Jia, Angela Capel
- **Copyright**: Copyright © 2023 Yifan Jia, Angela Capel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08241 (`arXiv:2301.08241v3`); DOI: https://doi.org/10.22331/q-2024-05-02-1331; Quantum 8, 1331 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source paper. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

Every formalizable definition, lemma, proposition, theorem, corollary, remark, and open conjecture in `ReviewVersionQuantumfinal.tex` (`arXiv:2301.08241v3`) is formalized under standard Lean axioms:

- **Matrix Algebra Length & Wie-Length (`Papers.arxiv_2301_08241.Basic`, `Papers.arxiv_2301_08241.WordSpanBounds`, `Papers.arxiv_2301_08241.Errata`)**:
  - Generating systems, length `genLength` (`ℓ(S)`), and algebra length `algebraLength` (`ℓ(M_n(ℂ))`), together with the general bound `genLength_le_sq : genLength A ≤ n ^ 2` (Definition 1).
  - Wie-generating systems and Wie-length `wieLength` (`Wieℓ(S)`, Definition 2).
  - Stabilization of fixed-length word spans `wordSpan_eq_top_of_ge`, `wordSpan_eq_top_of_two_le`, and `wieLength_stabilizes` (Lemma 1).
  - Comparison bounds `genLength_le_wieLength`, `wieLength_le_of_one_mem`, `wieLength_le_of_genLength_eq_one`, and the general repaired inequality `wieLength_le_of_isWieGeneratingSystem` / `lemma2_repaired : genLength A ≤ wieLength A ∧ wieLength A ≤ (n ^ 2 + n) * genLength A` for every Wie-generating system (Lemma 2), together with the explicit Pauli counterexample `lemma2_counterexample` (`pauliXYPair` in `Matrix (Fin 2) (Fin 2) ℂ`) showing the necessity of the Wie-generating hypothesis and the non-degenerate joint witness `exists_isWieGeneratingSystem_nondegenerate`.
  - Canonical `Prop` formulations `PazConjecture` (Conjecture 1), `QuantumWielandtConjecture` (Conjecture 2), and `WieLengthLinearInLengthConjecture` (Section 3.2).
- **Generic Quantum Wielandt's Inequality (`Papers.arxiv_2301_08241.ZariskiMeasure`, `Papers.arxiv_2301_08241.GenericWielandt`)**:
  - Lebesgue nullity of nonzero multivariate polynomial zero loci on real/complex coordinate spaces and `Fin g → Matrix (Fin n) (Fin n) ℂ`.
  - Rooted `g`-ary heap sweeping-word construction (`exists_words_wordVecDetPoly_ne_zero`), existence of a `g`-tuple spanning `Matrix (Fin n) (Fin n) ℂ` at length `2 * Nat.clog g n` (`exists_wordSpan_eq_top_two_mul_clog`), and **Theorem 1** (`generic_quantum_wielandt`, `generic_quantum_wielandt_clog_real`): for all `g ≥ 2` and `n ≥ 1`, the set of tuples `A : Fin g → Matrix (Fin n) (Fin n) ℂ` failing `IsWieGeneratingSystem A ∧ wieLength A ≤ 2 * Nat.clog g n` has Lebesgue measure zero.
- **Matrix Product States (`Papers.arxiv_2301_08241.MPS`)**:
  - Periodic translation-invariant MPS `mpsState` and boundary-to-bulk contraction map `mpsGamma` (`Γ_L`), together with the Perez-García et al. equivalence `injective_mpsGamma_iff_wordSpan_eq_top` and `injective_mpsGamma_iff_wieLength_le`.
  - **Corollary 1** (`generic_mpsGamma_injective`): `mpsGamma (L := L) A` is injective almost surely whenever `2 ≤ g`, `1 ≤ n`, and `2 * Nat.clog g n ≤ L`.
  - **Corollary 2** (`mps_unique_ground_state_of_injective`, `generic_mps_unique_ground_state`): construction of the `(L + 1)`-local frustration-free parent Hamiltonian on a periodic ring of `M ≥ L + 1` sites, proving Hermiticity, positive semidefiniteness, and 1-dimensional ground-state kernel `ℂ ∙ mpsStateVec A` almost surely at `L = 2 * Nat.clog g n` for all `2 ≤ g` and `1 ≤ n`.
  - Condition C1 (`IsConditionC1`, requiring `1 ≤ L`) and Conjecture 4 (`InjectivityGammaLConjecture`).
- **Projected Entangled Pair States (`Papers.arxiv_2301_08241.PEPS`, `Papers.arxiv_2301_08241.PEPSParentHamiltonian`, `Papers.arxiv_2301_08241.PEPSStringBondUniqueness`, `Papers.arxiv_2301_08241.PEPSUniqueGroundState`, `Papers.arxiv_2301_08241.PEPSHighDim`)**:
  - **Theorem 2** (`exists_pepsSquareGamma2D_injective`, `generic_pepsSquareGamma2D_injective`): 2D string-bond PEPS tensor construction and Lebesgue nullity of the non-injective locus of `pepsSquareGamma2D (L := L)` for `4 ≤ g`, `1 ≤ n`, and `2 * Nat.clog (Nat.sqrt g) n ≤ L`.
  - 2D local parent Hamiltonian `pepsParentHamiltonian2D` on a periodic torus `ZMod M₁ × ZMod M₂`: Hermiticity (`isHermitian_pepsParentHamiltonian2D`), frustration-freeness (`pepsParentHamiltonian2D_inner_self_nonneg`), zero-energy ground-state property (`pepsParentHamiltonian2D_apply_torusVec_eq_zero`), string-bond torus factorization and ground-state uniqueness (`stringBond_unique_ground_state`), and almost-sure uniqueness of the translation-invariant 2D PEPS ground state (`generic_pepsParentHamiltonian2D_unique_ground_state`, `generic_pepsParentHamiltonian2D_unique_ground_state_of_two_le`).
  - **Corollary 3** (`generic_pepsInjectivityIndexMD_le`, `generic_pepsInjectivityIndexMD_le_two_mul_clog`): higher-dimensional `m`-D hypercube PEPS generic upper bound `i(A) ≤ 2 * Nat.clog ⌊g^{1/m}⌋ n` for `1 ≤ m`, `2 ^ m ≤ g`, and `2 ≤ n` (and `≤ max 1 (2 * Nat.clog ⌊g^{1/m}⌋ n)` for `1 ≤ n`), together with the non-degenerate witness `exists_isNormalPEPSMD_nondegenerate`.
  - **Remark 1** (`pepsHyperCubeGamma_injective_card_le`, `pepsInjectivityIndexMD_ge_log`, `pepsInjectivityIndexMD_ge_log_of_normal`): dimension-counting lower bound `2 * m * Real.logb g n ≤ i(A)`.
- **Quantum Channels & Appendix A (`Papers.arxiv_2301_08241.QuantumChannel`, `Papers.arxiv_2301_08241.ArvesonChannel`)**:
  - Kraus set `krausSet n g` (`W_{n,g}`), quantum channel `krausChannel`, primitivity index `primitivityIndex` (`q(Φ)`), eventual full Kraus rank index `eventuallyFullKrausRankIndex` (`i(A)`), `primitivityIndex_le_wieLength`, and the non-degenerate primitive Kraus channel witness `exists_primitive_krausChannel_nondegenerate`.
  - **Appendix A (Aubrun–Bai)**: Zariski density of `𝕋^n` in `ℂ^n` (`zariskiClosure_torus_eq_univ`, Lemma 1), `U(n)` in `M_n(ℂ)` (`zariskiClosure_unitaryGroup_eq_univ`, Lemma 2), and `W_{n,g}` in `M_n(ℂ)^g` (`zariskiClosure_krausSet_eq_univ`, Proposition 1).
  - **Corollary 4** (`generic_kraus_wieLength_le`, `generic_quantum_channel_primitivityIndex`): Stinespring dilation projection `stinespringKrausProj`, Arveson Haar-induced probability measure `arvesonKrausMeasure`, zero-locus nullity theorem `arvesonKrausMeasure_zeroLocus_eq_zero`, and full-measure matching `Θ(log n)` bounds `2 * Real.logb g n ≤ wieLength A ≤ 2 * Nat.clog g n` and `Real.logb g n ≤ primitivityIndex (krausChannel A hA) ≤ 2 * Nat.clog g n`.
  - Conjecture 5 (`QuantumChannelPrimitivityConjecture`) and the zero-error capacity dichotomy (`HasZeroErrorBlockCode`, `not_hasZeroErrorBlockCode_of_primitivityIndex_le`).
- **Lie Algebras & Witt's Formula (`Papers.arxiv_2301_08241.FreeLieWitt`, `Papers.arxiv_2301_08241.LieAlgebra`)**:
  - Right-nested Lie bracket filtration `nestedBracketSubmodule`, `lieSpan_eq_iSup_nestedBracketSubmodule` (Lemma 3), and Lie-length `lieLength` (Definition 3).
  - **Theorem 3** (`witt_dimension_formula`, `witt_dimension_formula_rat`, `moebius_eq_sum_primitive_roots`): Witt's dimension formula for the degree-`k` homogeneous part of the free Lie algebra over an arbitrary field `K` on `g` generators, proved via the weighted PBW basis of `UniversalEnvelopingAlgebra K (FreeLieAlgebra K (Fin g))` and Möbius inversion.
  - Real Lie algebra `specialUnitaryLieSubalgebra` (`𝔰𝔲(n)`), explicit `(n^2 - 1)`-element basis `suBasis`, Conjecture 6 (`SULieLengthConjecture`), and **Lemma 4** (`generic_su_lieLength_eq_min`): Lebesgue nullity of non-minimal Lie-generating tuples in `𝔰𝔲(n)^g`.

## Formalization Notes

All references below refer to the compiled LaTeX source `ReviewVersionQuantumfinal.tex` (`arXiv:2301.08241v3`, *Quantum* 8, 1331 (2024), DOI `10.22331/q-2024-05-02-1331`).

1. **Wie-Generating Hypothesis in Lemma 2 and Section 3.2 (`ReviewVersionQuantumfinal.tex:308–326`)**:
   - Lemma 2 states that for any finite generating subset $S \subseteq M_n(\mathbb{C})$ (meaning words of length $\le \ell$ in $S \cup \{\mathds{1}\}$ span $M_n(\mathbb{C})$), $\ell(S) \le \mathtt{Wie}\ell(S) \le (n^2 + n)\,\ell(S) < \infty$.
   - When $\mathds{1} \notin \operatorname{span}(S)$ and $S$ is not assumed to be a Wie-generating system, fixed-length matrix products can remain confined to a proper subspace even though cumulative products span $M_n(\mathbb{C})$, so $\mathtt{Wie}\ell(S)$ is undefined (totalized to `0` in Lean).
   - In `Papers/arxiv_2301_08241/Errata.lean`, `Papers.arxiv_2301_08241.lemma2_counterexample` exhibits the Pauli pair $S = \{X, Y\}$ (`pauliXYPair`) in $M_2(\mathbb{C})$, proving `IsGeneratingSystem pauliXYPair` with `genLength pauliXYPair = 2` while `¬ IsWieGeneratingSystem pauliXYPair` (and `wieLength pauliXYPair = 0`).
   - In `Papers/arxiv_2301_08241/WordSpanBounds.lean` and `Papers/arxiv_2301_08241/Basic.lean`, we formalize the sharp repaired inequality (`Papers.arxiv_2301_08241.wieLength_le_of_isWieGeneratingSystem` and `Papers.arxiv_2301_08241.lemma2_repaired`) for every Wie-generating system `A`, as well as `wieLength_le_of_one_mem` when $\mathds{1} \in S$ and `wieLength_le_of_genLength_eq_one` when $\ell(S) = 1$, together with the non-degenerate joint witness `Papers.arxiv_2301_08241.exists_isWieGeneratingSystem_nondegenerate`. For the same reason, `WieLengthLinearInLengthConjecture` (Section 3.2, line 321) takes `IsWieGeneratingSystem A`.

2. **Ring Size `M ≥ L + 1` in Corollary 2 (`ReviewVersionQuantumfinal.tex:484–487`) and Condition C1 (`line 456`)**:
   - In Corollary 2 (line 486), the text writes $M \geq L$ sites with an $(L + 1)$-local parent Hamiltonian (where $L + 1$ consecutive sites around a periodic ring require $M \geq L + 1$, or `M ≥ max 2 (L + 1)` in deterministic `mps_unique_ground_state_of_injective`). In `Papers/arxiv_2301_08241/MPS.lean`, `generic_mps_unique_ground_state` proves unique ground state for all `M ≥ 2 * Nat.clog g n + 1` (using `L = 2 * Nat.clog g n`, including `L = 0, M ≥ 1` at `n = 1` via `unique_ground_state_one_dim_of_ne_zero`).
   - In Condition C1 (`ReviewVersionQuantumfinal.tex:456`), `IsConditionC1` requires `1 ≤ L` alongside `wordSpan A L = ⊤` (for `n = 1`, `L = 0` would otherwise admit `A = 0` whose `Γ_m` is identically `0` for `m ≥ 1`).

3. **String-Bond Tensor Indexing in Theorem 2 (`ReviewVersionQuantumfinal.tex:537`)**:
   - In the proof of Theorem 2 (line 537), for physical dimension $g = d^2$ and two $d$-element generating families $\{B_1, \dots, B_d\}$ and $\{\tilde{B}_1, \dots, \tilde{B}_d\}$, the text writes $A_k^v = B_{i_k}$ and $A_k^h = \tilde{B}_{j_k}$ with $k = i_k(n - 1) + j_k$ (writing the virtual bond dimension $n$ instead of $d$). As used later in the same proof (line 565), the bijection uses base $d$, which `stringBondTensor2D` and `embedGrid2D` in `Papers/arxiv_2301_08241/PEPS.lean` implement directly.

4. **Degenerate Base Case $n = 1$ in Theorem 2 and Corollary 3 (`ReviewVersionQuantumfinal.tex:522–528, 597`)**:
   - When $n = 1$, $\lceil \log_{\lfloor g^{1/m}\rfloor} 1 \rceil = 0$, whereas patch/hypercube injectivity and the 2D parent Hamiltonian construction require a positive block scale `L ≥ 1`.
   - For Theorem 2 in `Papers/arxiv_2301_08241/PEPSUniqueGroundState.lean`, `generic_pepsParentHamiltonian2D_unique_ground_state` uses the `(max 1 L + 1) × (max 1 L + 1)`-local parent Hamiltonian and periodic torus size guard `M₁, M₂ ≥ max 1 L + 1` for all `1 ≤ n`, alongside the literal `(L + 1) × (L + 1)` / `M₁, M₂ ≥ L + 1` version `generic_pepsParentHamiltonian2D_unique_ground_state_of_two_le` for `2 ≤ n`.
   - For Corollary 3 in `Papers/arxiv_2301_08241/PEPSHighDim.lean`, `generic_pepsInjectivityIndexMD_le` formulates the bound with `max 1 (2 * Nat.clog ⌊g^{1/m}⌋ n)` for all `1 ≤ n` and proves the literal `2 * Nat.clog ⌊g^{1/m}⌋ n` bound (`generic_pepsInjectivityIndexMD_le_two_mul_clog`) for `2 ≤ n`.

5. **Base Subscript in Appendix A (`ReviewVersionQuantumfinal.tex:868`)**:
   - Appendix A (line 868) writes $\mathtt{Wie}\ell(S) \le 2 \lceil \log n \rceil$ without the base-$g$ subscript used in Theorem 1 (line 350) and Corollary 4; `generic_kraus_wieLength_le` and `generic_quantum_channel_primitivityIndex` in `Papers/arxiv_2301_08241/ArvesonChannel.lean` use the exact base-$g$ bound `2 * Nat.clog g n`.

6. **Positivity Side Condition at $n = 1, A = 0$ in Lemma 1 (`ReviewVersionQuantumfinal.tex:296–302`)**:
   - Lemma 1 states that if $S$ is a Wie-generating system of $M_n(\mathbb{C})$ with $\mathtt{Wie}\ell(S) = k$, then length-$m$ words span $M_n(\mathbb{C})$ for every $m \ge k$, implicitly using the paper's positive-integer convention $k \in \mathbb{N}_+$.
   - In Lean, `wordSpan A 0 = ℂ ∙ (1 : Matrix (Fin n) (Fin n) ℂ)` (the empty product is `1`), which already equals `⊤` when `n = 1`. Thus for `n = 1` and the zero tuple `A = 0`, we have `wordSpan A 0 = ⊤` and `wieLength A = 0`, while `wordSpan A m = ⊥ ≠ ⊤` for all `m ≥ 1`.
   - Accordingly, in `Papers/arxiv_2301_08241/Basic.lean`, `Papers.arxiv_2301_08241.wordSpan_eq_top_of_ge` assumes `1 ≤ k` and `Papers.arxiv_2301_08241.wieLength_stabilizes` assumes `hpos : 1 ≤ wieLength A ∨ 2 ≤ n` (while `Papers.arxiv_2301_08241.wordSpan_eq_top_of_two_le` holds unconditionally for all `2 ≤ n`).

## File Structure

- `Papers/arxiv_2301_08241/` — Root umbrella module importing all paper modules.
- `Papers/arxiv_2301_08241/Basic.lean` — Definitions 1–2, Conjectures 1–2, Lemmas 1–2, Section 3.2 conjecture.
- `Papers/arxiv_2301_08241/WordSpanBounds.lean` — Repaired general Lemma 2 upper bound (`wieLength_le_of_isWieGeneratingSystem`, `lemma2_repaired`) and non-degenerate witness.
- `Papers/arxiv_2301_08241/Errata.lean` — Compiling Pauli counterexample (`lemma2_counterexample`) for Lemma 2.
- `Papers/arxiv_2301_08241/ZariskiMeasure.lean` — Lebesgue measure-zero bridges for polynomial zero loci.
- `Papers/arxiv_2301_08241/GenericWielandt.lean` — Theorem 1 via rooted `g`-ary heap sweeping words.
- `Papers/arxiv_2301_08241/MPS.lean` — Section 5.1: MPS injectivity, Corollaries 1–2, parent Hamiltonian uniqueness, Conjecture 4.
- `Papers/arxiv_2301_08241/PEPS.lean` — Section 5.2: 2D PEPS contraction, string-bond tensor, Theorem 2 injectivity.
- `Papers/arxiv_2301_08241/PEPSParentHamiltonian.lean` — Section 5.2: 2D local parent Hamiltonian on a periodic torus.
- `Papers/arxiv_2301_08241/PEPSStringBondUniqueness.lean` — Section 5.2: 2D torus string-bond factorization and ground-state uniqueness.
- `Papers/arxiv_2301_08241/PEPSUniqueGroundState.lean` — Section 5.2: Zariski-open ground-state uniqueness for 2D PEPS parent Hamiltonians (Theorem 2).
- `Papers/arxiv_2301_08241/PEPSHighDim.lean` — Section 5.2: Corollary 3 (`m`-D PEPS upper bound) and Remark 1 (logarithmic lower bound).
- `Papers/arxiv_2301_08241/QuantumChannel.lean` — Section 5.3 & Appendix A: channel primitivity and Zariski density of `W_{n,g}`.
- `Papers/arxiv_2301_08241/ArvesonChannel.lean` — Section 5.3 & Appendix A: Arveson measure, Corollary 4, Conjecture 5, zero-error capacity.
- `Papers/arxiv_2301_08241/FreeLieWitt.lean` — Sections 6.1–6.2: nested brackets (Lemma 3), Lie-length (Definition 3), Witt's formula over arbitrary fields (Theorem 3).
- `Papers/arxiv_2301_08241/LieAlgebra.lean` — Sections 6.3–6.4: `𝔰𝔲(n)` basis, Conjecture 6, Lemma 4.
- `Papers/arxiv_2301_08241/README.md` — This overview and attribution document.
- `Papers/arxiv_2301_08241/formalization.yaml` — Formalization metadata (`v0.4`).
