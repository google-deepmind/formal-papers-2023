# Hybrid Classical-Quantum Text Search Based on Hashing (`arXiv:2311.01213`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of all compiled definitions, lemmas, properties, and theorems in
*Hybrid classical-quantum text search based on hashing* (`arXiv:2311.01213`) by Farid Ablayev,
Marat Ablayev, and Nailya Salikhova, proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Hybrid classical-quantum text search based on hashing*
- **Author(s)**: Farid Ablayev, Marat Ablayev, Nailya Salikhova
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.01213 (`arXiv:2311.01213v1`)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

Given a binary text `string = b₁ … b_N` and a binary pattern `w` of length `m < N` that occurs
uniquely among the `n = N + 1 - m` length-`m` substrings `V(string, m) = {w₀, …, w_{n-1}}`, the
paper introduces:

1. **Auxiliary quantum procedure `𝒜1`**, which applies `⌊π / (4 θ)⌋ = O(√n)` Grover iterations
   (`θ = arcsin(1 / √n)`) to a three-register quantum vocabulary state
   `|string⟩ = n^{-1/2} ∑_k |k⟩ ⊗ |v_k⟩ ⊗ |1⟩` using a three-step phase-kickback oracle `𝒪_{f_v}`
   and reflection diffusion `2|string⟩⟨string| - I`, recovering the unique matching index with error
   probability at most `1 / n`.
2. **Algorithm `𝒜`**, which samples a prime `p` uniformly from the first `d = cnm` primes `P_d`
   (`c ≥ 3`), hashes words via Freivalds prime remainders `v(w) = bin(a(w) mod p)` of bit-length
   `O(log n + log m)`, and invokes `𝒜1`, achieving space complexity `S^{𝒜}(n, m) = O(log n + log m)`,
   query complexity `Q^{𝒜}(n, m) = O(√n)`, and error probability `Er^{𝒜}(V, w) ≤ 1/c + 1/n`.
3. **Algorithm `𝒜2`**, which generalizes `𝒜` to an arbitrary strongly `(n, ε)`-universal family of
   `(m, l)`-hash functions, achieving space complexity `S^{𝒜2}(n, l) = O(log n + l)`, query
   complexity `Q^{𝒜2}(n) = O(√n)`, and error probability `Er^{𝒜2}(V, w) ≤ ε + 1/n`.

The formalization directly reuses upstream mathematical infrastructure from `Mathlib` (Chebyshev's
prime-counting inequalities `Mathlib.NumberTheory.Chebyshev`), `TauCeti`
(`TauCeti.NumberTheory.PrimeCounting`), `Cslib` (`Cslib.BitString`, `Cslib.Probability.PMF`), and
`CslibFrontier` (`Cslib.Quantum.grover`, `Cslib.Quantum.grover_success`, `Cslib.Quantum.pauliX`,
`Cslib.Quantum.pauliZ`, `Cslib.Quantum.Gate.hadamardMatrix`, `Cslib.Probability.IsUniversalHash`,
and `Cslib.Probability.PMF.toOuterMeasure_bind_toReal_le_mul_add_mul`).

## Module Layout

- `Papers/arxiv_2311_01213/` — Root export umbrella for `namespace Papers.arxiv_2311_01213`.
- `Papers/arxiv_2311_01213/Defs.lean` — Binary word encodings (`wordVal`, `binRep`), text
  vocabularies (`vocabOfString`, `OccursUniquely`), first `d` primes (`firstPrimes`), Freivalds
  hash family (`freivaldsFamily`), strongly `(n, ε)`-universal hash families
  (`IsStronglyUniversalHash`), and bad key/prime sets (`badKeySet`, `badPrimeSet`, `badPrimeProb`).
- `Papers/arxiv_2311_01213/PrimeHashing.lean` — Explicit two-sided Chebyshev bounds on `p_d`
  (`chebyshev_nthPrime_bounds`), Lemma 1 (`lemma_space_vw`), Motwani–Raghavan prime-collision
  counting (`card_collidingPrimes_lt`), Property 2 (`property_pr_bad`), and Property 3
  (`property_freivalds_hash`).
- `Papers/arxiv_2311_01213/QuantumSearch.lean` — Single-qubit gates (`gateI`, `gateX`, `gateZ`,
  `gateH`), three-register space `VocabState` and qubit equivalence (`vocabStateEquivQubits`),
  three-step oracle `vocabPhaseOracle` with kickback theorem (`vocabPhaseOracle_apply`), reflection
  diffusion (`vocabDiffusion`), Grover amplitude recurrence (`groverAlpha_beta_succ`), Property 1
  (`property_pr1_query_bound`, `property_pr1_isBigO`), `Er^{𝒜1} ≤ 1/n` (`procA1_error_le`), and
  Section 3.1 diffusion counterexamples.
- `Papers/arxiv_2311_01213/Algorithms.lean` — Algorithms `𝒜2` and `𝒜`, error decomposition
  `(\ref{error_A})` (`algA2ErrorProb_le_badProb_add`), Theorem 2 (`theorem_a2_plus`,
  `theorem_a2_plus_text`), Theorem 1 (`theorem_a`, `theorem_a_text`), unconditional non-vacuity
  witness (`nonvacuity_theorem_a_text`), and the Definition 1 exact-cardinality counterexample.

## Correspondence with `arXiv:2311.01213`

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2311_01213` |
| :--- | :--- |
| Basic gates `I, X, Z, H` (`main.tex:154-180`) | `gateI`, `gateX`, `gateZ`, `gateH`, `basic_gates_unitary` |
| Oracle `𝒪_{f_v}` kickback (`main.tex:257-283`) | `hadamardAux`, `bitOracle`, `vocabPhaseOracle`, `vocabPhaseOracle_apply`, `vocabPhaseOracle_ket_true` |
| Theorem 1 (`\label{th_a2}`, `main.tex:372-380`) | `theorem_a`, `theorem_a_text`, `spaceA_le_uniform` |
| Chebyshev prime bounds (`main.tex:401-402`) | `chebyshev_nthPrime_lower`, `chebyshev_nthPrime_upper`, `chebyshev_nthPrime_bounds` |
| Lemma 1 (`\label{space_v(w)}`, `main.tex:390-399`) | `lemma_space_vw`, `freivaldsHashLen_le_uniform` |
| Property 1 (`\label{pr1}`, `main.tex:423-427`) | `property_pr1_query_bound`, `property_pr1_isBigO` |
| Grover recurrence & amplitudes (`main.tex:431-455`) | `groverAlpha_beta_zero`, `groverAlpha_sq_add_mul_groverBeta_sq`, `groverAlpha_beta_succ`, `groverIter_apply_unique` |
| Error decomposition `(\ref{error_A})` (`main.tex:474-477`) | `algA2ErrorProb_le_badProb_add` |
| Collision bound `(\ref{p_bad_2})` (`main.tex:497-501`) | `card_collidingPrimes_lt`, `freivaldsFamily_isUniversalHash` |
| Property 2 (`\label{pr_bad}`, `main.tex:485-489`) | `property_pr_bad` |
| Error bound `(\ref{error_A1})` (`main.tex:515-517`) | `procA1_success_ge`, `procA1_error_le` |
| Definition 1 (`main.tex:542-556`) | `IsStronglyUniversalHash`, `isStronglyUniversalHash_one_iff`, `isStronglyUniversalHash_iff_card_eq` |
| Property 3 (`\label{freivalds_hash}`, `main.tex:569-573`) | `property_freivalds_hash_universal`, `property_freivalds_hash` |
| Theorem 2 (`\label{th_a2+}`, `main.tex:638-645`) | `theorem_a2_plus`, `theorem_a2_plus_text` |

## Formalization Notes

Three minor statement discrepancies in the compiled preprint (`arXiv:2311.01213`, `main.tex`) were
identified and clarified during formalization, each documented by a compiling public theorem under
standard Lean axioms:

1. **Inversion operator in Procedure `𝒜1` (`main.tex:286-288`, `arXiv:2311.01213`)**: Section 3.1
   writes the matrix `ℛ` with normalizing factor `1 / log n` instead of `1 / n`, and describes
   applying `𝒟 = 2ℛ - I^{\otimes \log n}` only to the first register. At `n = 4` (`log₂ 4 = 2`),
   `2((1 / 2) J₄) - I₄` is not unitary (`Papers.arxiv_2311_01213.literal_R_diffusion_not_unitary`),
   and even with the corrected factor `1 / 4`, applying `(2 (1/4) J₄ - I₄) ⊗ I` solely on the index
   register yields no amplitude amplification on a 4-element distinct vocabulary (measurement
   probability `1/4` rather than `1` after one step,
   `Papers.arxiv_2311_01213.firstRegister_diffusion_no_amplification`). Defining the diffusion step
   as the reflection `vocabDiffusion V = (ℂ ∙ vocabState V).reflection = 2|string⟩⟨string| - I`
   reproduces the exact amplitude recurrence (`main.tex:443`), closed form (`main.tex:454`), and
   `1 / n` error bound (`main.tex:515-517`) used in Section 4.2.
2. **Chebyshev inequality at `d = 1` (`main.tex:401-402`, `arXiv:2311.01213`)**: The proof of Lemma 1
   states `a d ln d < p_d < A d ln d` for all `d = 1, 2, …`, which cannot hold at `d = 1` because
   `ln 1 = 0` while `p₁ = 2` (`Papers.arxiv_2311_01213.chebyshev_prime_upper_false_at_one`). The
   formalization proves the two-sided inequality for all `d ≥ 2` (`chebyshev_nthPrime_bounds`),
   which covers every `d = cnm` with `c ≥ 3`, `n ≥ 2`, `m ≥ 1`.
3. **Subset cardinality in Definition 1 (`main.tex:546-550`, `arXiv:2311.01213`)**: Reading
   Definition 1 strictly over exact `n`-element subsets `S ⊆ {0, 1}^m \ {w}` makes the condition
   vacuous whenever `n ≥ 2^m`. On the 5-bit text `00101` (`N = 5`, `m = 2`, `n = 4 = 2^2`), `w = 00`
   occurs uniquely, and the constant hash family vacuously satisfies the exact-`4`-subset condition
   with `ε = 0` yet incurs error probability `3/4 > 0 + 1/4`
   (`Papers.arxiv_2311_01213.exact_card_strongly_universal_counterexample`). Formulating
   `IsStronglyUniversalHash` with `S.card ≤ n` (and `w ∉ S`) is equivalent to exact `n`-subsets
   whenever `n < 2^m` (`isStronglyUniversalHash_iff_card_eq`), coincides with standard
   `ε`-universality at `n = 1` (`isStronglyUniversalHash_one_iff`), and makes Theorem 2 hold
   unconditionally for all `n ≥ 2`, `m ≥ 1`.
