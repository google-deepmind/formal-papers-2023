# On the Extremality of the Tensor Product of Quantum Channels (`arXiv:2305.05795v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On the Extremality of the Tensor Product of Quantum Channels*
- **Author(s)**: James Miller S. T. da Silva
- **Copyright**: Copyright © 2023 James Miller S. T. da Silva (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05795 (`arXiv:2305.05795v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, preliminary lemmas, propositions, theorems, corollaries, and explicit counterexamples in `on_the_extremality_of_the_tensor_product_of_quantum_channels.tex` (`arXiv:2305.05795v1`) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.

All declarations are isolated inside `namespace Papers.arxiv_2305_05795` and formulated on canonical `CStarMatrix`, `CompletelyPositiveMap`, `QuantumInformation.IsTracePreserving`, `Matrix.gram`, `Matrix.kronecker`, and `Set.extremePoints` carriers.

## Module & Section Correspondence

| Module | Paper Section | Key Formalized Results |
|:--- |:--- |:--- |
| `Papers/arxiv-2305.05795/GramAndConvex.lean` | Section 2.1 & 2.2 | Hilbert–Schmidt inner product `hsInner` and multiplicativity `hsInner_kronecker` (Eq. 1); Gram matrix invertibility criteria `linearIndependent_iff_isUnit_gram` (Lemma 2.1), `gram_hsToEuclidean_kronecker` (Lemma 2.2), and `linearIndependent_kronecker` (Lemma 2.3); Krein–Milman convex hull theorem `convexHull_extremePoints_eq_of_isCompact` (Theorem 2.4). |
| `Papers/arxiv-2305.05795/ChannelSets.lean` | Section 2.3.1–2.3.3 | Completely positive, trace-preserving, and unital map sets (`cpSet`, `cptSet`, `ucpSet`, `ucptSet`, `ucptEndSet`); Choi rank `choiRank` and multiplicativity `choiRank_kronecker` (Lemma 2.6, Corollary 2.7); Heisenberg duality `linearDual` (Lemmas 2.5, 2.8; Proposition 2.13); convexity, compactness, and tensor-product closure (Propositions 2.9–2.10, 2.14, 2.17; Lemmas 2.12, 2.16, 2.19). |
| `Papers/arxiv-2305.05795/ExtremeCharacterizations.lean` | Section 2.3.1–2.3.3 | Choi's extreme $CPT(X, Y)$ characterization `mem_extremePoints_cptSet_iff` (Theorem 2.11 / Watrous Theorem 2.31); extreme $UCP(X, Y)$ characterization `mem_extremePoints_ucpSet_iff` (Theorem 2.15); Landau–Streater extreme $UCPT(X)$ characterization `mem_extremePoints_ucptEndSet_iff` (Theorem 2.18 / Watrous Theorem 4.21). |
| `Papers/arxiv-2305.05795/QubitExtremeUnitary.lean` | Section 3.3 (background) | Proof that every extreme point of $UCPT(X)$ for $\dim X = 2$ is a unitary channel `exists_unitary_of_mem_extremePoints_ucptEndSet_card_two` (Watrous Theorem 4.23). |
| `Papers/arxiv-2305.05795/MainResults.lean` | Section 3.1–3.3 | Extremality preservation under tensor products for $CPT$ maps `kronecker_mem_extremePoints_cptSet` (Theorem 3.1) and $UCP$ maps `kronecker_mem_extremePoints_ucpSet` (Theorem 3.2); tensoring $UCPT$ maps with unitary channels `kronecker_unitary_mem_extremePoints_ucptEndSet_iff` (Proposition 3.3); extremality preservation for $UCPT$ maps when $\dim X = 2$ or $\dim Y = 2$ `kronecker_mem_extremePoints_ucptEndSet_of_card_eq_two` (Theorem 3.4); Choi-rank bound `choiRank_le_sqrt_two_mul_card_of_mem_extremePoints_ucptEndSet` and non-extremality criterion `not_kronecker_mem_extremePoints_ucptEndSet_of_rpow_lt_choiRank` (Theorem 3.5). |
| `Papers/arxiv-2305.05795/Counterexamples.lean` | Section 3.3 (Eqs. 12–20) | Explicit $3 \times 3$ and $4 \times 4$ extreme $UCPT$ channels `ohnoChannel3` and `ohnoChannel4` (Ohno 2010, Theorems 2.5–2.6) with Choi ranks $4$ and $5$, and proofs that $\varepsilon_n \otimes \varepsilon_m \notin \mathrm{ext}(UCPT(\mathbb{C}^n \otimes \mathbb{C}^m))$ for all $n, m \in \{3, 4\}$. |
| `Papers/arxiv_2305_05795/` | Root re-export | Publicly imports all modules of the formalization. |
