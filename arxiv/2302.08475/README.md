# Formalization of *The tilted CHSH games: an operator algebraic classification* (`arXiv:2302.08475v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of Alexander Frei and Azin Shahiri, *The tilted CHSH games: an operator algebraic classification* (`arXiv:2302.08475v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

See [Formalization Notes](#formalization-notes) for two minor algebraic sign/factor discrepancies identified during formalization (`arXiv:2302.08475v1`):
1. The $(uv \otimes -, - \otimes 4uv)$ entry in the optimal correlation table (`Quantum-state.tex`, Theorem `THEOREM:TILTED:QUANTUM-STATE`, line 254; `Introduction.tex`, Theorem C, line 206) is `-4ad|w_+|·|w_-|` rather than `+4ad|w_+|·|w_-|` (refuted at $(\alpha, \beta) = (1, 0)$ by `counterexample_table_entry_uv_4uv` and `counterexample_twoPlayer_uv_4uv`).
2. In the proof of Theorem `THEOREM:TILTED:QUANTUM-STATE` (`Quantum-state.tex`, line 446), $\bra{\phi} v \otimes uvu \ket{\phi}$ evaluates to $ad|w_-|(1 + 2s(\mathrm{Bob}))$ rather than $2ad|w_+|(1 + 2s(\mathrm{Bob}))$ (refuted at $(\alpha, \beta) = (1, 0)$ by `counterexample_higher_moment_v_uvu`).

All notes below refer to the compiled LaTeX source of Alexander Frei and Azin Shahiri, *The tilted CHSH games: an operator algebraic classification*, `arXiv:2302.08475v1`.

### 1. Sign of the $(uv \otimes -, - \otimes 4uv)$ Entry in the Optimal Correlation Table

- **Source location**: `Quantum-state.tex`, Theorem `THEOREM:TILTED:QUANTUM-STATE` (line 254), and `Introduction.tex`, Intro Theorem C (line 206).
- **Note**: In the correlation table for the unique state $\phi$ maximizing
  $$\mathrm{CHSH}(\alpha, \beta) = \alpha u \otimes (u + v) + v \otimes (u - v) + 2\beta u \otimes 1$$
  in the quantum region $\frac{2\beta}{1 + \beta^2} < \alpha^2 < \frac{1}{\beta^2}$, the bottom-right entry $\phi(uv \otimes 4uv)$ is printed as $4ad|w_+| \cdot |w_-|$.
- **Mathematical explanation**: Setting $w_\pm = u_B \pm v_B = |w_\pm| Z_B, |w_-| X_B$ with anticommuting self-adjoint Pauli unitaries $Z_B, X_B$ ($X_B Z_B = -Z_B X_B$), we have
  $$4 u_B v_B = (w_+ + w_-)(w_+ - w_-) = (|w_+|^2 - |w_-|^2) 1 - 2|w_+||w_-| Z_B X_B.$$
  On the unique maximizing Schmidt state $\ket{\phi} = a\ket{00} + d\ket{11}$ ($a, d > 0$), $\bra{\phi}(Z_A X_A \otimes Z_B X_B)\ket{\phi} = +2ad$, while $\bra{\phi}(Z_A X_A \otimes 1)\ket{\phi} = 0$. Consequently,
  $$\phi(u_A v_A \otimes 4 u_B v_B) = -2|w_+||w_-|(2ad) = -4ad|w_+| \cdot |w_-|,$$
  which is strictly negative throughout the open quantum region $\frac{2\beta}{1 + \beta^2} < \alpha^2 < \frac{1}{\beta^2}$.
- **Formalized counterexample and repair**:
  - Counterexamples at $(\alpha, \beta) = (1, 0)$ (the standard CHSH point inside the quantum region): `Papers.arxiv_2302_08475.counterexample_table_entry_uv_4uv` (fiberwise on $M_2 \otimes M_2$) and `Papers.arxiv_2302_08475.counterexample_twoPlayer_uv_4uv` (for every optimal state on `TwoPlayerCStarAlgebra`) prove $\phi(u_A v_A \otimes 4 u_B v_B) = -4 \neq 4 = 4ad|w_+||w_-|$.
  - Amended theorems: `Papers.arxiv_2302_08475.tiltedCHSH_moment_table` and `Papers.arxiv_2302_08475.tiltedCHSH_twoPlayer_moment_table` prove all $16$ entries of the correlation table with the exact value $-4ad|w_+| \cdot |w_-|$ in position $(uv \otimes -, - \otimes 4uv)$.

### 2. Higher-Moment Evaluation $\bra{\phi} v \otimes uvu \ket{\phi}$

- **Source location**: `Quantum-state.tex`, proof of Theorem `THEOREM:TILTED:QUANTUM-STATE` (line 446).
- **Note**: In the illustrative higher-moment derivation at the end of the proof, the source writes
  $$\bra{\phi} v \otimes uvu \ket{\phi} = -\bra{\phi} v \otimes v \ket{\phi} + 2s(\mathrm{Bob})\bra{\phi} v \otimes u \ket{\phi} = 2ad|w_+|\bigl(1 + 2s(\mathrm{Bob})\bigr).$$
- **Mathematical explanation**: From Row 3 of the correlation table (`Quantum-state.tex`, line 252), $\phi(v \otimes 2u) = 2ad|w_-|$ and $\phi(v \otimes 2v) = -2ad|w_-|$, so $\phi(v \otimes u) = ad|w_-|$ and $\phi(v \otimes v) = -ad|w_-|$. Substituting these into $-\phi(v \otimes v) + 2s(\mathrm{Bob})\phi(v \otimes u)$ yields
  $$\phi(v \otimes uvu) = ad|w_-|\bigl(1 + 2s(\mathrm{Bob})\bigr)$$
  (with $|w_-|$ and factor $1$ rather than $2|w_+|$).
- **Formalized counterexample and repair**:
  - Counterexample at $(\alpha, \beta) = (1, 0)$: `Papers.arxiv_2302_08475.counterexample_higher_moment_v_uvu` proves that for every optimal state $\phi$ on `TwoPlayerCStarAlgebra`, $\phi((v_A \otimes 1)(1 \otimes u_B v_B u_B)) = \sqrt{2}/2 \neq \sqrt{2} = 2ad|w_+|(1 + 2s(\mathrm{Bob}))$.
  - Amended theorems: `Papers.arxiv_2302_08475.tiltedCHSH_higher_moment_v_uvu` and `Papers.arxiv_2302_08475.tiltedCHSH_twoPlayer_higher_moment_v_uvu` establish the exact identity $\phi((v_A \otimes 1)(1 \otimes u_B v_B u_B)) = ad|w_-|(1 + 2s(\mathrm{Bob}))$.

## Source & Attribution

- **Title**: *The tilted CHSH games: an operator algebraic classification*
- **Author(s)**: Alexander Frei, Azin Shahiri
- **Copyright**: Copyright © 2023 Alexander Frei, Azin Shahiri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.08475 (`arXiv:2302.08475v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

Every definition, proposition, theorem, and proof from the compiled source (`arXiv:2302.08475v1`) is formalized in Lean 4 under standard Lean axioms without additional axioms or placeholders:

1. **Universal C*-algebra of two involutions (`DihedralAlgebra.lean`)**: Formalizes the group presentation $\mathbb{Z}/2 * \mathbb{Z}/2 \cong \mathbb{Z} \rtimes \mathbb{Z}/2$ (`DihedralGroup 0`), its crossed-product/semidirect embedding $C^*(\mathbb{Z} \rtimes \mathbb{Z}/2) \hookrightarrow M_2(C^*(\mathbb{Z}))$, its faithful isometric embedding into $C([-1, 1], M_2(\mathbb{C}))$ for any continuous self-adjoint involutions $u, v$ satisfying $\{u(s), v(s)\} = 2s \cdot 1$, irreducibility on $(-1, 1)$, degeneracy at $s = \pm 1$, and Pauli relative-angle anticommutation identities.
2. **Binary-input binary-output games & real bias polynomials (`BinaryGames.lean`)**: Formalizes the faithful isometric embedding of the two-player C*-algebra $C^*(\mathbb{Z}/2 * \mathbb{Z}/2) \otimes_{\min} C^*(\mathbb{Z}/2 * \mathbb{Z}/2)$ into $C([-1, 1]^2, M_2(\mathbb{C}) \otimes M_2(\mathbb{C}))$, reduction of operator norms to fiberwise matrix norms, spectral projection decompositions, and affine translation of real bias polynomials into binary-outcome nonlocal games.
3. **Quantum value and phase separation (`TiltedCHSHValue.lean`)**: Formalizes the tilted CHSH operator $\mathrm{CHSH}(\alpha, \beta) = \alpha u \otimes (u + v) + v \otimes (u - v) + 2\beta u \otimes 1$, spectrum and sign symmetries, the anticommuting Pauli triple norm formula, exact fiber norm-squared evaluation, the quantum value $4(1 + \alpha^2)(1 + \beta^2)$, local values $4(1 + \beta)^2$ and $4(\alpha + \beta)^2$, phase-separation boundaries, global optimization over $[-1, 1]^2$, uniqueness of the optimal anticommutation parameters $(s(\mathrm{Alice}), s(\mathrm{Bob}))$, and failure of $\alpha \mapsto \alpha^{-1}$ symmetry.
4. **Maximising quotient reduction (`MaximisingQuotient.lean`)**: Formalizes C*-algebraic Cauchy–Schwarz null-space properties, proves surjectivity of restriction $C_0(X, A) \to C(\mathrm{best}, A)$ and the quotient isomorphism $C_0(X, A)/C_0(\mathrm{rest}, A) \cong C(\mathrm{best}, A)$, and proves that any state on $C_0(X, A)$ maximizing a bias element vanishes on the ideal of functions vanishing on the norm-attaining locus and factors uniquely through both the quotient and restriction C*-algebras.
5. **Unique optimal state and moment table (`TiltedCHSHState.lean`)**: Proves operator-algebraic uniqueness of the optimal state on $M_2(\mathbb{C}) \otimes M_2(\mathbb{C})$ in the quantum region $\frac{2\beta}{1 + \beta^2} < \alpha^2 < \frac{1}{\beta^2}$, establishes all $16$ entries of the correlation and higher-moment table and the higher-moment identity $\phi(v \otimes uvu)$, characterizes maximal and partial entanglement, and includes a compiling counterexample documenting the sign repair in `## Formalization Notes`.
6. **End-to-end classification on `TwoPlayerCStarAlgebra` (`TiltedCHSHClassification.lean`)**: Connects the fiberwise norm and state uniqueness theorems back to the universal two-player C*-algebra $C^*(\mathbb{Z}/2 * \mathbb{Z}/2) \otimes_{\min} C^*(\mathbb{Z}/2 * \mathbb{Z}/2)$, proving global norm and symmetry theorems for `tiltedCHSH α β`, maximising-locus characterizations across all three phase regions (`(Q)`, `(L1)`, `(La)`), Hahn–Banach state extension, representation-free uniqueness of optimal states on `TwoPlayerCStarAlgebra`, the abstract $4 \times 4$ moment table and anticommutation obstruction, explicit Schmidt eigenbasis decomposition, finite word span, non-vacuity of the quantum region, and representation-free counterexamples for both formalization notes.

## Source-to-Module Map

| Source section / result (`arXiv:2302.08475v1`) | Lean module | Main declarations (`Papers.arxiv_2302_08475`) |
|:--- |:--- |:--- |
| Section 1 (`Representations.tex`, Prop. p. 4, Thm. 1.2 / Thm. A) | `Papers/arxiv-2302.08475/DihedralAlgebra.lean` | `semidirectEmbedding`, `semidirectEmbedding_injective`, `representationTheory_injective`, `representationTheory_isometry`, `fiberRepresentation_surjective_of_mem_Ioo`, `pauliAngleGen_anticomm` |
| Section 2 (`Binary-games.tex`, Prop. 3.1) | `Papers/arxiv-2302.08475/BinaryGames.lean` | `TwoPlayerCStarAlgebra`, `twoPlayerEmbedding`, `twoPlayerEmbedding_injective`, `norm_twoPlayer_eq_iSup_fiber`, `realPolynomial_to_nonlocalGame`, `realPolynomial_optimal_state_iff` |
| Section 3 & Appendix (`Quantum-value.tex`, `Optimisation.tex`, Thm. 4.1 / Thm. B) | `Papers/arxiv-2302.08475/TiltedCHSHValue.lean` | `tiltedCHSHFiber`, `tiltedCHSHContinuous`, `norm_pauli_triple_add_one`, `norm_tiltedCHSHFiber_sq`, `tiltedCHSH_quantumValue`, `tiltedCHSH_localValue_one`, `tiltedCHSH_localValue_alpha`, `tiltedCHSH_global_sup_norm_sq`, `tiltedCHSH_unique_optimal_anticommutation` |
| Section 4, Part 1 (`Quantum-state.tex`, Prop. 5.1 / Intro Prop.) | `Papers/arxiv-2302.08475/MaximisingQuotient.lean` | `maximisingSet`, `vanishingIdeal`, `restrictToMaximisingSet_surjective`, `maximisingQuotientStarAlgEquiv`, `state_vanishes_on_nonMaximising_of_norm_eq`, `state_factors_through_maximisingQuotient`, `state_factors_through_maximisingRestriction`, `state_factors_through_maximisingQuotient_compact` |
| Section 4, Part 2 (`Quantum-state.tex`, Thm. 5.2 / Thm. C — fiberwise) | `Papers/arxiv-2302.08475/TiltedCHSHState.lean` | `tiltedCHSH_maximisingSet_eq_singleton`, `tiltedCHSH_unique_optimal_state`, `tiltedCHSH_moment_table`, `tiltedCHSH_higher_moment_v_uvu`, `tiltedCHSH_maximally_entangled_iff`, `tiltedCHSH_schmidt_rank_two_iff`, `counterexample_table_entry_uv_4uv` |
| Sections 3–4 (`Quantum-value.tex`, `Quantum-state.tex`, Intro Thms. B & C — `TwoPlayerCStarAlgebra`) | `Papers/arxiv-2302.08475/TiltedCHSHClassification.lean` | `tiltedCHSH`, `tiltedCHSH_norm_sq_global`, `tiltedCHSH_maximisingSet_local_one`, `tiltedCHSH_maximisingSet_local_alpha`, `exists_state_extension_twoPlayer`, `tiltedCHSH_unique_optimal_twoPlayerState`, `tiltedCHSH_twoPlayer_moment_table`, `tiltedCHSH_twoPlayer_higher_moment_v_uvu`, `tiltedCHSH_twoPlayer_anticomm_obstruction`, `optimalVector_schmidt_decomp`, `fiber_word_span_eq_top`, `counterexample_twoPlayer_uv_4uv`, `counterexample_higher_moment_v_uvu`, `quantum_region_nonempty` |
| Umbrella export | `Papers/arxiv_2302_08475/` | Re-exports all six modules |
