# Formalization of `arXiv:2311.07124v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Daizhan Cheng and Changxi Li, *"Design of zero-determinant strategies and its application to networked repeated games"* (`arXiv:2311.07124v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record five localized typographical discrepancies identified while formalizing Daizhan Cheng and Changxi Li, *"Design of zero-determinant strategies and its application to networked repeated games"* (`arXiv:2311.07124v1`, `main.tex`). Each item includes a compiling Lean 4 counterexample on genuine mathematical carriers satisfying all standing assumptions of the paper, followed by the repaired formalization.

---

### 1. Dimension transposition in the structure matrix of a finite mapping

- **Source location**: Section 2.1, Proposition 2.3 (`\label{p2.1.3}`, eq. `\label{2.1.2}`), `main.tex`, lines 252–256 (`arXiv:2311.07124v1`).
- **Note**: For a finite mapping $f : \mathcal{D}_m \to \mathcal{D}_n$, Proposition 2.3 states that there exists a unique logical matrix $M_f \in \mathcal{L}_{m \times n}$ such that $f(x) = M_f x$ when $j \in \mathcal{D}_m$ is identified with $\delta_m^j \in \Delta_m \subset \mathbb{R}^m$ and $f(j) \in \mathcal{D}_n$ with $\delta_n^{f(j)} \in \Delta_n \subset \mathbb{R}^n$. Because $x$ has $m$ rows and $f(x)$ has $n$ rows, $M_f$ must have dimensions $n \times m$ ($M_f \in \mathcal{L}_{n \times m}$) rather than $m \times n$.
- **Lean counterexample**: `Papers.arxiv_2311_07124.errata_prop2_1_3_dim_mismatch` in `Papers/arxiv_2311_07124/RepeatedGameModel.lean`. For $m = 2$ and $n = 3$, any $M \in \mathcal{L}_{2 \times 3}$ and $x = \delta_2^1 \in \mathcal{M}_{2 \times 1}$ yield $M \ltimes x \in \mathcal{M}_{4 \times 3}$ (neither $3$ rows nor $1$ column), and by cardinality ($3^2 = 9 > 8 = 2^3$) no injective assignment can represent mappings $\mathcal{D}_2 \to \mathcal{D}_3$ inside $\mathcal{L}_{2 \times 3}$.
- **Amended formalization**: `Papers.arxiv_2311_07124.existsUnique_structureMatrix` and `Papers.arxiv_2311_07124.existsUnique_structureMatrix_semiTensor` establish existence and uniqueness of $M_f \in \mathcal{L}_{n \times m}$.

---

### 2. Arity index in multi-variable deterministic and stochastic structure matrices

- **Source location**: Section 2.1, Corollaries 2.4 and 2.5 (`\label{c1.2.4}` and `\label{c1.2.5}`), `main.tex`, lines 275 and 299 (`arXiv:2311.07124v1`).
- **Note**: Given $n$ inputs $x_1, \dots, x_n$ ($x_i \in \mathcal{D}_{k_i}$ or $\Upsilon^{k_i}$, $\kappa = \prod_{i=1}^n k_i$) and $m$ outputs $y_1, \dots, y_m$ ($y_j \in \mathcal{D}_{p_j}$ or $\Upsilon^{p_j}$, $\rho = \prod_{j=1}^m p_j$) with component structure matrices $M_1, \dots, M_m$, both corollaries write $M_F = M_1 * M_2 * \cdots * M_n$ instead of the $m$-fold Khatri–Rao product $M_F = M_1 * M_2 * \cdots * M_m \in \mathcal{M}_{\rho \times \kappa}$.
- **Lean counterexample**: `Papers.arxiv_2311_07124.errata_cor1_2_4_arity_mismatch` in `Papers/arxiv_2311_07124/RepeatedGameModel.lean`. For $n = 2$ binary inputs ($k = (2, 2)$, $\kappa = 4$) and $m = 3$ binary outputs ($p = (2, 2, 2)$, $\rho = 8$), the $n$-fold product $M_1 * M_2$ has $4 \ne 8$ rows and ignores $M_3$, assigning the same $2$-fold matrix to mappings $(f_1, f_2, f_3)$ and $(f_1, f_2, f_3')$ that differ in $f_3$.
- **Amended formalization**: `Papers.arxiv_2311_07124.existsUnique_multiStructureMatrix` and `Papers.arxiv_2311_07124.existsUnique_stochasticStructureMatrix` use the $m$-fold lexicographic Khatri–Rao product `lexKhatriRao M`.

---

### 3. Column-index typo in the $2 \times 2$ PEE transition matrix

- **Source location**: Section 2.2, Example 2.6 (`\label{e1.2.6}`, eq. `\label{2.2.8}`), `main.tex`, lines 453 and 456–460 (`arXiv:2311.07124v1`).
- **Note**: In eq. `\label{2.2.8}`, entry $(4, 4)$ of the middle matrix prints $p^4_{1,2} p^1_{2,2}$ instead of $p^4_{1,2} p^4_{2,2}$, and the third matrix repeats $(p_1, p_2)$ and $(q_1, q_2)$ across the four columns instead of indexing the four columns by $(p_1, q_1), (p_2, q_2), (p_3, q_3), (p_4, q_4)$.
- **Lean counterexample**: `Papers.arxiv_2311_07124.errata_ex1_2_6_col_index` in `Papers/arxiv_2311_07124/RepeatedGameModel.lean`. For interior column-random strategies $p = (1/2, 1/3, 1/4, 1/5)$ and $q = (1/2, 1/2, 1/2, 1/2)$, the true PEE transition matrix `twoByTwoPeeMatrix p q` differs at entry $(1, 2)$ ($1/6 \ne 1/4$) from the displayed third matrix.
- **Amended formalization**: `Papers.arxiv_2311_07124.twoByTwoPeeMatrix_col_entries` and `Papers.arxiv_2311_07124.transpose_reindex_twoByTwoPeeMatrix_eq_pressDysonMatrix`.

---

### 4. Sign and entry typos in the three-player numerical examples

- **Source location**: Section 3.2, Example 3.5 (`\label{e4.1}`(i)–(ii), eqs. `\label{4.4}`–`\label{4.5}`), `main.tex`, lines 793, 802, 816, and 833 (`arXiv:2311.07124v1`).
- **Note**:
  1. In Example 3.5(i) (Pinning Strategy), line 793 prints $E c_2 = r_2 = -3$ and line 802 prints $p_{2,2} = (0.1) V^c_3 + (0.3)\mathbf{1}_{12}^\top + \xi_{2,2}$. Under the positive sign $+(0.3)\mathbf{1}_{12}^\top$, the first coordinate of $p_{2,2}$ is $0.1(9) + 0.3 + 0 = 1.2 > 1$, violating permissibility; with $E c_3 = 3$ and $-(0.3)\mathbf{1}_{12}^\top$, the formula yields the printed permissible vector `[0.6, 0.2, 0.1, 0.15, 0.25, 0.5, 0.55, 0.25, 0.7, 0.35, 0.15, 0.4]`.
  2. In Example 3.5(ii) (Extortion Strategy), line 816 prints $+4$ instead of $-4$ as the seventh coordinate of $V^c_2$, and line 833 prints $p_{2,3} - \xi_{2,3}$ instead of $p_{2,2} - \xi_{2,2}$. Under $V^c_2[7] = +4$, the seventh coordinate of $p_{2,2}$ is $351/250 = 1.404 > 1$, and using $\xi_{2,3}$ gives fifth coordinate $32/25 = 1.28 > 1$; with $V^c_2[7] = -4$ and $\xi_{2,2}$, both designed rows match eq. `\label{4.5}` identically.
- **Lean counterexamples**: `Papers.arxiv_2311_07124.errata_ex4_1_pinning_sign` and `Papers.arxiv_2311_07124.errata_ex4_1_extortion_entry` in `Papers/arxiv_2311_07124/NumericalExamples.lean`.
- **Amended formalization**: `Papers.arxiv_2311_07124.ex4_1_pinning_design_and_permissible`, `Papers.arxiv_2311_07124.ex4_1_pinning_remark_available`, and `Papers.arxiv_2311_07124.ex4_1_extortion_design_and_available`.

---

### 5. Sign typo $-\xi_{1,1}$ in the networked repeated game ZD strategy formulas

- **Source location**: Section 4.2, unnumbered displayed equations on `main.tex`, lines 1075, 1083, and 1163 (`arXiv:2311.07124v1`).
- **Note**: When specializing Proposition 3.2 ($p_{i,j} = \mu_{i,j} \ell_{i,j}(V^c) + \xi_{i,j}$) to player $A$ in the 9-vertex Prisoner's Dilemma network and to a player $i$ in the cycle ring network, lines 1075, 1083, and 1163 write $-\xi_{1,1}$ instead of $+\xi_{1,1}$. Because $(p_{1,1} - \xi_{1,1}) \cdot x^* = 0$ at any stationary distribution $x^*$, setting $p_{1,1} = \mu_0 \ell_0(V^c) - \xi_{1,1}$ implies $\mu_0 \ell_0(E c_i, E c_{-i}, 1) = 2 (\xi_{1,1} \cdot x^*) > 0$ whenever $L$ is primitive, so the target linear payoff relation $\ell_0(E c_i, E c_{-i}, 1) = 0$ is never satisfied. (Additionally, in the cycle ring example at line 1163, the slope $0.5$ admits no permissible parameters in $[0, 1]^6$ for any Prisoner's Dilemma payoffs $S < P < R < T$, whereas slopes $\ell > 1$ are permissible and available.)
- **Lean counterexamples**: `Papers.arxiv_2311_07124.errata_sec4_2_minus_xi_sign`, `Papers.arxiv_2311_07124.errata_sec4_2_minus_xi_inhabited_witness`, and `Papers.arxiv_2311_07124.not_isPermissibleZDDesign_cycle_slope_half` in `Papers/arxiv_2311_07124/NetworkedRepeatedGame.lean`.
- **Amended formalization**: `Papers.arxiv_2311_07124.fig1PlayerA_pinning_available`, `Papers.arxiv_2311_07124.fig1PlayerA_extortion_available`, and `Papers.arxiv_2311_07124.cycleGraph_extortion_available` using $+\xi_{1,1}$.

## Source & Attribution

- **Title**: *Design of zero-determinant strategies and its application to networked repeated games*
- **Author(s)**: Daizhan Cheng, Changxi Li
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2311.07124 (`arXiv:2311.07124v1`); arXiv math.OC (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Content

All formalizable definitions, propositions, lemmas, theorems, corollaries, and numerical/network examples in Sections 2–4 and Appendix items 1–4 of `main.tex` (`arXiv:2311.07124v1`) are formalized under standard Lean axioms inside `namespace Papers.arxiv_2311_07124`, built directly on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`Matrix`, `Matrix.semiTensor`, `Matrix.IsPrimitive`, `Matrix.colStochastic`, `ProbabilityTheory.IsProbDist`, `SimpleGraph`, `Sym`).

- **Semi-Tensor Product Modeling & Profile Evolutionary Equations** (`RepeatedGameModel.lean`):
  - Standard basis vectors $\delta_m^j \in \Delta_m$, logical matrices $\mathcal{L}_{n \times m}$, column-random matrices $\Upsilon_{n \times m}$ (`isColRandomMatrix_iff_mem_colStochastic`), and STP evaluations (`Matrix.semiTensor`).
  - Existence and uniqueness of logical structure matrices $M_f \in \mathcal{L}_{n \times m}$ (`existsUnique_structureMatrix`, `existsUnique_structureMatrix_semiTensor`) and $m$-fold Khatri–Rao multi-variable structure matrices (`existsUnique_multiStructureMatrix`, `existsUnique_stochasticStructureMatrix`).
  - Finite non-cooperative games $\mathcal{G}_{[n; k_1, \dots, k_n]}$, unique payoff row vectors $V^c_i$, strategy evolutionary equations (SEE), profile evolutionary equations (PEE), $2 \times 2$ Press–Dyson transpose conjugation (`transpose_reindex_twoByTwoPeeMatrix_eq_pressDysonMatrix`), boundary non-primitivity witness, and strict-positivity primitivity criteria (`isPrimitive_peeMatrix_of_mem_Ioo`).
- **Perron–Frobenius Spectral Theory & Adjugate Properties of Primitive PEEs** (`PrimitivePEE.lean`):
  - Perron root $\rho(L) = 1$, spectral bound $|\mu| \le 1$, and unique unit-modulus eigenvalue $\mu = 1$ for primitive column-stochastic PEE matrices (`perron_frobenius_spectrum_of_isPrimitive_colStochastic`).
  - Unique strictly positive stationary distribution $u$ and rank-one convergence $\lim_{t \to \infty} L^t = u \mathbf{1}_\kappa^T > 0$ (`tendsto_pow_primitiveStationaryVec`, `exists_pos_rankOne_pow_limit_of_isPrimitive_colStochastic`).
  - Shifted matrix $M = L - I_\kappa$ with $\mathrm{rank}(M) = \kappa - 1$, rank-one adjugate $\mathrm{rank}(M^*) = 1$, nonzero columns $\mathrm{Col}_j(M^*) = \mu_j u$ ($\mu_j \ne 0$), Laplace row-replacement determinant formula $\det(M.\mathrm{updateRow}\,j\,w) = \mu_j (w \cdot u)$, and ergodic trajectory limits.
- **Universal Zero-Determinant Design Formula & Availability Theory** (`ZeroDeterminantDesign.lean`):
  - Strategy extraction vectors $\xi_{i,j} = \ltimes_{\tau=1}^n \gamma_\tau$, action slices $\Phi_{i,j}$, row extraction $\xi_{i,j}^\top L = \sum_{a \in \Phi_{i,j}} \mathrm{Row}_a(L) = [p^1_{i,j}, \dots, p^\kappa_{i,j}]$ (`lem3vc_strategyExtractVec`), and linear independence of $\{\xi_{i,j}\}$.
  - Ueda–Tanaka subspace characterization (`IsZDStrategy`), universal multi-player asymmetric ZD design formula for $k_i - 1$ affine payoff relations (`zdDesignRow_enforces_payoff_relations`, `multiPlayer_zdDesignRow_enforces_payoff_relations`, `expectedPayoff_cesaro_enforces_relation`), permissibility (`IsPermissibleZDDesign`), and unique stochastic matrix completion (`existsUnique_colRandomMatrix_extending`).
  - Necessary and sufficient stationary-distribution availability criteria ($\lim_{t \to \infty} L^t = \mu \mathbf{1}_\kappa^T$ and $\mathrm{rank}(L - I_\kappa) = \kappa - 1$, `hasLimitingStationaryDist_iff_tendsto_pow_and_rank`), Laplace row-replacement determinant proof (`zdSingleRow_enforces_via_det_updateRow`), primitive-PEE availability (`isZDAvailable_of_isPrimitive`), and the $2 \times 2$ block lower triangular non-available counterexample (`permissible_not_available_counterexample`).
- **Numerical Three-Player Asymmetric Examples** (`NumericalExamples.lean`):
  - Concrete game shape $\mathcal{G}_{[3; 2, 3, 2]}$ ($\kappa = 12$) with explicit action slices, extraction vectors, and $12 \times 12$ PEE Laplacian verification.
  - Pinning and extortion ZD strategy designs for player 2, exact rational verification of the printed $12$-dimensional strategy vectors, and primitive-PEE availability proofs (`ex4_1_pinning_design_and_permissible`, `ex4_1_pinning_remark_available`, `ex4_1_extortion_design_and_available`).
- **Networked Repeated Games & Fictitious Opponent Player Reduction** (`NetworkedRepeatedGame.lean`):
  - Symmetric two-player games (`SymmetricTwoPlayerGame`), networked repeated games $G^{nr} = ((N, E), G, \Pi)$, unordered action-histogram FOP strategies `FopStrategy k d ≃ Sym (Fin k) d`, stars-and-bars cardinality $\binom{k + d - 1}{d} = \frac{(k + d - 1)!}{(k - 1)!\, d!} \le k^d$ (`card_fopStrategy_eq_choose`, `card_fopStrategy_lt_pow`), and exact pairwise-to-FOP payoff identities (`sum_neighbor_payoff_eq_fopSelfPayoff`, `sum_neighbor_payoff_eq_fopOppPayoff`).
  - Formalization of the 9-vertex non-homogeneous Prisoner's Dilemma network (players $A, B, C$ of degrees $2, 3, 4$) and arbitrary-size cycle ring networks `SimpleGraph.cycleGraph (n + 3)`, including pinning and extortion availability theorems and the slope-$1/2$ permissibility obstruction (`not_isPermissibleZDDesign_cycle_slope_half`).

## Source-to-Module Map

| Paper Section (`main.tex`) | Lean Module |
|:--- |:--- |
| Section 1 (Notation), Subsections 2.1–2.2, Remark 2.3.2(i)–(ii) | `Papers/arxiv_2311_07124/RepeatedGameModel.lean` |
| Subsection 2.3 (Propositions 2.3.1, 2.3.3–2.3.5), Appendix items 1–3 | `Papers/arxiv_2311_07124/PrimitivePEE.lean` |
| Subsection 3.1 (Lemma 3.1–Corollary 3.11), Appendix item 4 | `Papers/arxiv_2311_07124/ZeroDeterminantDesign.lean` |
| Subsection 3.2 (Example 3.5, Remark 3.6) | `Papers/arxiv_2311_07124/NumericalExamples.lean` |
| Subsections 4.1–4.2 (Definition 4.1, Table 1, Figures 1–2, Remark 4.4) | `Papers/arxiv_2311_07124/NetworkedRepeatedGame.lean` |
| Top-level aggregation | `Papers/arxiv_2311_07124/` |
