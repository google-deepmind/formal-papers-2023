# A Logarithmic Decomposition for Information (`arXiv:2305.07554v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Keenan J. A. Down, Pedro A. M. Mediano
- **Title**: *A Logarithmic Decomposition for Information*
- **Source**: [`arXiv:2305.07554v1`](https://arxiv.org/abs/2305.07554) (`arXiv` cs.IT, 2023)
- **Umbrella Module**: `Papers/arxiv_2305_07554/`
- **Namespace**: `Papers.arxiv_2305_07554`

## Scope

This directory contains a complete Lean 4 formalization of `arXiv:2305.07554v1` verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

The paper constructs a signed measure space $(\Delta(\Omega), \mathcal{P}(\Delta(\Omega)),
\mu_{L^\circ})$ on the simplicial complex $\Delta(\Omega) = \mathcal{P}(\Omega) \setminus
\{\varnothing\}$ of a finite outcome space $\Omega$ by applying Möbius inversion to the Baez–Fritz–Leinster
total entropy loss $L(S) = (\sum_{x \in S} x) \log(\sum_{x \in S} x) - \sum_{x \in S} x \log x$.
It proves that the resulting interior loss atoms $L^\circ(\omega_1, \dots, \omega_n)$ have
intrinsic alternating signs $(-1)^n L^\circ(\omega_1, \dots, \omega_n) \ge 0$ for $n \ge 2$ via an
inductive analysis of their higher partial derivatives, refines Yeung's $I$-measure on arbitrary
$I$-diagram regions via variable boundary-crossing contents $\mathcal{C}(X) \subseteq \Delta(\Omega)$,
characterizes the Gács–Körner common information (via almost-sure equality on $p.\mathrm{support}$
for nonempty families $K \neq \varnothing$, matching `InformationTheory.gacsKornerCommonInfo`) as
$L^\circ[\mathrm{Dis}_p(\bigcap_i \mathcal{C}(X_i))]$ (and $L^\circ[\mathrm{Dis}(\bigcap_i
\mathcal{C}(X_i))]$ under full support), and introduces the class $\mathcal{L}(A)$ of
logarithmically decomposable variable quantities.

## Section-to-Module Mapping

| Paper Section | Lean Module | Summary |
|:--- |:--- |:--- |
| Section II & Section III (Part 1) | `Papers/arxiv_2305_07554/ComplexAndLoss.lean` | Outcome complex $\Delta(\Omega)$ (Definition 1), open and closed simplices $B^\circ(S)$ and $B(S)$ (Example 2, Figure 1), total loss $L(S)$ (Definition 4), entropy-difference realization $L(A) = H(X) - H(X')$ (eq. 4), $H(X) = L(p_1, \dots, p_n)$ (eq. 6), and partition loss law (Lemma 22, eqs. 38–39). |
| Section III (Part 2) | `Papers/arxiv_2305_07554/InteriorLoss.lean` | Zero entropy of vertices (Remark 3), interior loss $L^\circ(S)$ via Möbius inversion (Definition 5, Remark 6), signed measure $\mu_{L^\circ}$ on $\Delta(\Omega)$ (Theorem 7), geometric partition law (Lemma 22), alternating product-of-$\sigma$ identity (Lemma 8), and boundary vanishing / continuity as $x \to 0$ (Lemma 9). |
| Section III (Part 3) | `Papers/arxiv_2305_07554/AnalyticProperties.lean` | Recursive derivative difference $E_n(x) = E_{n-1}(x) - E_{n-1}(x + p_n)$, alternating derivatives and signs of $L^\circ$ (Theorem 11), asymptotic limit $\lim_{x \to \infty} L^\circ(p_1, \dots, p_{n-1}, x) = -L^\circ(p_1, \dots, p_{n-1})$ (Lemma 10), and magnitude bound $\lvert L^\circ(p_1, \dots, p_{n-1}, \tau)\rvert < \lvert L^\circ(p_1, \dots, p_{n-1})\rvert$ (Corollary 12). |
| Section IV.A | `Papers/arxiv_2305_07554/InformationQuantities.lean` | Boundary-crossing content $\mathcal{C}(X) \subseteq \Delta(\Omega)$ (Definition 13), 4-outcome atom decomposition (Example 14, Figures 2–3), and consistency of $L^\circ$ with Shannon entropy, conditional entropy, mutual information, multivariate co-information, and Yeung's $I$-measure (Theorem 15). |
| Sections IV.B & IV.C | `Papers/arxiv_2305_07554/CommonInformation.lean` | Order-reversing partition lattice embedding, discernible subsets and maximally discernible subset $\mathrm{Dis}(S)$ (Definition 18), support-restricted infrastructure (`supportPMF`, `supportVarContent`, `supportMaxDiscernible`), Gács–Körner common information $C_{\mathrm{GK}}(X_K)$ on $p.\mathrm{support}$ for $K \neq \varnothing$ with bridge to `InformationTheory.gacsKornerCommonInfo` (Definition 16, Theorem 17, Remark 19, `diagonalBoolPMF` counterexample, Figure 4), and logarithmically decomposable variable quantities $\mathcal{L}(A)$ (Definitions 20 & 21). |

## Mathematical Fidelity Table

| Paper Item | Source Location (`main.tex`) | Informal Statement | Lean Declaration(s) | Module | Status | Notes |
|:--- |:--- |:--- |:--- |:--- |:--- |:--- |
| Definition 1 | Lines 203–213, eq. (1) | Outcome complex $\Delta(\Omega) = \bigcup_{k=1}^N \Omega_k \cong \mathcal{P}(\Omega) \setminus \{\varnothing\}$, open/closed simplices $B^\circ(S), B(S)$ | `outcomeSubsetsOfCard`, `outcomeComplex`, `mem_outcomeComplex_iff`, `outcomeComplex_eq_biUnion_powersetCard`, `card_outcomeComplex`, `openSimplex`, `closedSimplex` | `ComplexAndLoss.lean` | Verified | $\lvert\Delta(\Omega)\rvert = 2^{\lvert\Omega\rvert} - 1$. |
| Example 2 & Fig. 1 | Lines 216–250, eq. (2) | 4-outcome complex $\Delta(\{1,2,3,4\})$ and sub-tetrahedron $B(1,2,4)$ | `closedSimplex_eq_biUnion_openSimplex`, `card_closedSimplex`, `disjoint_closedSimplex`, `example_fin4_card_outcomeComplex`, `example_fin4_closedSimplex_124`, `card_example_fin4_closedSimplex_124` | `ComplexAndLoss.lean` | Verified | Formalizes the sub-tetrahedron $B(1,2,4)$ depicted in Figure 1. |
| Remark 3 | Lines 252–254 | Vertices $B(\omega)$ carry zero entropy in the constructed measure space | `interiorLoss_singleton`, `interiorLossSet_openSimplex_singleton` | `InteriorLoss.lean` | Verified | Proves $L^\circ(\{\omega\}) = 0$ and $L^\circ(B^\circ(\{\omega\})) = 0$. |
| Definition 4 & eqs. (3)–(6) | Lines 265–300, eqs. (3)–(6) | Total loss $L(A) = H(X) - H(X')$, $L(p_1, \dots, p_n) \ge 0$, $H(X) = L(p_1, \dots, p_n)$, and $L(p) = 0$ | `totalLoss`, `totalLoss_eq_sum_negMulLog`, `totalLoss_eq_log_div_prod_rpow`, `totalLoss_singleton`, `totalLoss_nonneg`, `totalLoss_univ_eq_pmfShannonEntropyReal`, `mergedVar`, `shannonEntropy_sub_mergedVar_eq_totalLoss` | `ComplexAndLoss.lean` | Verified | Connects `totalLoss` directly to `InformationTheory.pmfShannonEntropyReal`. |
| Definition 5 & Remark 6 | Lines 304–331, eqs. (7)–(9) | Interior loss $L^\circ(T) = \sum_{S \subseteq T} (-1)^{\lvert T\rvert - \lvert S\rvert} L(S)$ and Möbius inversion $L(T) = \sum_{S \subseteq T} L^\circ(S)$ | `interiorLoss`, `interiorLoss_empty`, `interiorLoss_singleton`, `interiorLoss_pair`, `totalLoss_eq_sum_powerset_interiorLoss`, `totalLoss_eq_sum_closedSimplex_interiorLoss`, `interiorLoss_eq_totalLoss_sub_sum_ssubsets` | `InteriorLoss.lean` | Verified | Möbius inversion on the subset lattice. |
| Theorem 7 | Lines 337–344 | $(\Delta(\Omega), \Sigma, L^\circ)$ with $L^\circ(S) = \sum_{b \in S} L^\circ(b)$ is a finite signed measure space | `interiorLossSet`, `interiorLossSet_closedSimplex`, `interiorLossSet_outcomeComplex`, `interiorLossSignedMeasure`, `interiorLossSignedMeasure_apply`, `interiorLossSignedMeasure_empty`, `interiorLossSignedMeasure_union`, `interiorLossSignedMeasure_m_iUnion` | `InteriorLoss.lean` | Verified | Realized as a canonical `MeasureTheory.SignedMeasure (Finset Ω)`. |
| Lemma 8 | Lines 348–369, proof lines 855–879, eqs. (10)–(12), (22)–(23) | For $\sigma(S) = (\sum_{x \in S} x)^{\sum_{x \in S} x}$ and $A_k = \prod_{\lvert S\rvert=k} \sigma(S)$, $L^\circ(p_1, \dots, p_n) = \sum_{k=1}^n (-1)^{n-k} \log A_k$ ($n \ge 2$) | `sigmaTerm`, `prodSigmaCard`, `tupleInteriorLoss`, `interiorLoss_eq_sum_alternating_sum_mul_log`, `interiorLoss_eq_sum_alternating_log_prodSigmaCard`, `tupleInteriorLoss_eq_sum_alternating_log_prodSigmaCard`, `tupleInteriorLoss_one_ne_log_prodSigmaCard` | `InteriorLoss.lean` | Verified | Sharp for $n \ge 2$; see `## Formalization Notes` Item 1 for $n = 1$. |
| Lemma 9 | Lines 373–380, proof lines 882–911, eq. (13) | $\lim_{x \to 0} L^\circ(p_1, \dots, p_n, x) = 0$ and continuous extension by $0$ when any $p_i = 0$ | `interiorLoss_eq_zero_of_mem_eq_zero`, `tupleInteriorLoss_snoc_zero`, `tupleInteriorLoss_cons_zero`, `tupleInteriorLoss_eq_zero_of_exists_eq_zero`, `continuous_tupleInteriorLoss_snoc`, `tendsto_tupleInteriorLoss_snoc_zero`, `tendsto_tupleInteriorLoss_snoc_zero_right` | `InteriorLoss.lean` | Verified | Continuity on all of $\mathbb{R}$ via `Continuous.mul_log`. |
| Lemma 10 | Lines 382–390, proof lines 913–932, eqs. (14), (29) | $\lim_{x \to \infty} \lvert L^\circ(p_1, \dots, p_{n-1}, x)\rvert = \lvert L^\circ(p_1, \dots, p_{n-1})\rvert$ (and unsigned limit $-L^\circ(p_1, \dots, p_{n-1})$) for $n \ge 3$ | `tendsto_tupleInteriorLoss_snoc_atTop`, `tendsto_abs_tupleInteriorLoss_snoc_atTop`, `tendsto_tupleInteriorLoss_two_atTop` | `AnalyticProperties.lean` | Verified | Sharp for $n \ge 3$; see `## Formalization Notes` Item 2 for $n = 2$. |
| Theorem 11 | Lines 394–405, proof lines 934–1029, eqs. (15), (30)–(37) | Alternating partial derivatives $(-1)^{n+m-1} \partial_x^m L^\circ(x, p_2, \dots, p_n) > 0$ ($m \ge 1$) and $(-1)^n L^\circ(x, p_2, \dots, p_n) > 0$ ($m = 0$) for $n \ge 2$ | `interiorDerivSeq`, `interiorDerivSeq_one`, `interiorDerivSeq_snoc`, `hasDerivAt_tupleInteriorLoss_snoc`, `alternating_iteratedDeriv_interiorDerivSeq_pos`, `iteratedDeriv_succ_tupleInteriorLoss_snoc`, `alternating_iteratedDeriv_tupleInteriorLoss_snoc`, `alternating_sign_tupleInteriorLoss`, `alternating_sign_tupleInteriorLoss_nonneg`, `alternating_iteratedDeriv_tupleInteriorLoss_cons`, `alternating_iteratedDeriv_tupleInteriorLoss_unified`, `counterexample_alternatingDerivatives_sign_m1_n2` | `AnalyticProperties.lean` | Verified | Expressed on canonical `iteratedDeriv m`; see `## Formalization Notes` Item 3 for the $m \ge 1$ vs. $m = 0$ exponent parity. |
| Corollary 12 | Lines 406–412, proof lines 1031–1035, eq. (16) | For $n \ge 3$ and $\tau \ge 0$, $\lvert L^\circ(p_1, \dots, p_{n-1}, \tau)\rvert < \lvert L^\circ(p_1, \dots, p_{n-1})\rvert$ when $p_1, \dots, p_{n-1} > 0$ (and $\le$ for $p_i \ge 0$) | `abs_tupleInteriorLoss_snoc_lt`, `abs_tupleInteriorLoss_snoc_le`, `counterexample_interiorMagnitude_strict_at_zero_arg` | `AnalyticProperties.lean` | Verified | Sharp strict and non-strict forms; see `## Formalization Notes` Item 4. |
| Lemma 22 (Appendix) | Lines 1041–1066, eqs. (38)–(40) | Partition law $L(\sum_{\omega \in P_1} p_\omega, \dots, \sum_{\omega \in P_k} p_\omega) = L(\Omega) - \sum_{i=1}^k L(P_i) = L^\circ(\Delta(\Omega) \setminus \bigcup_i B(P_i))$ | `totalLoss_pair_merge`, `totalLoss_partition_law`, `totalLoss_partition_eq_interiorLossSet_sdiff` | `ComplexAndLoss.lean`, `InteriorLoss.lean` | Verified | Proved algebraically and geometrically via pairwise merging. |
| Definition 13 | Lines 440–450, eq. (18) | Variable boundary-crossing content $\mathcal{C}(X) \subseteq \Delta(\Omega)$ | `varContent`, `mem_varContent_iff`, `setoidContent`, `varContent_eq_setoidContent_ker`, `varContent_eq_sdiff_biUnion_closedSimplex_fiber`, `varContent_prod`, `varContent_restrict` | `InformationQuantities.lean` | Verified | Defined both for functions $X : \Omega \to \alpha$ and partitions `Setoid Ω`. |
| Example 14 & Figs. 2–3 | Lines 452–550 | 4-outcome variables $X \sim \{\{1,3\},\{2,4\}\}$ and $Y \sim \{\{1,2\},\{3,4\}\}$ and their 7 mutual logarithmic atoms | `example14VarX`, `example14VarY`, `example14_content_sdiff_left`, `example14_content_sdiff_right`, `example14_content_inter` | `InformationQuantities.lean` | Verified | Kernel-checked via `decide`. |
| Theorem 15 & eq. (17) | Lines 434, 554–561, proof lines 1072–1104, eqs. (17), (19), (41)–(44) | Consistency of $L^\circ$ with Shannon entropy, conditional entropy, mutual information, co-information, and Yeung's $I$-measure: $I(R) = \sum_{B \in \mathcal{C}(R)} L^\circ(B)$ | `pmfShannonEntropyReal_map_eq_interiorLossSet_varContent`, `shannonEntropyRVReal_eq_interiorLossSet_varContent`, `jointSubsetEntropy_eq_interiorLossSet_biUnion`, `jointSubsetEntropy_eq_subsetEntropyRVReal`, `pmfMutualInfoReal_eq_interiorLossSet_inter`, `toReal_mutualInfoRV_eq_interiorLossSet_inter`, `pmfCondEntropyReal_eq_interiorLossSet_sdiff`, `condEntropyRVReal_eq_interiorLossSet_sdiff`, `condMutualInfoRVReal_eq_interiorLossSet`, `coInformation_eq_interiorLossSet_interVarContent`, `condCoInformation_eq_interiorLossSet`, `coInformation_insert_eq_sub_condCoInformation`, `yeungIMeasure_eq_interiorLossSet_iDiagramRegionContent` | `InformationQuantities.lean` | Verified | All entropy, co-information, and $I$-measure definitions are grounded in `InformationTheory.pmfShannonEntropyReal` / `subsetEntropyRVReal`. |
| Definition 16, Theorem 17 & Remark 19 | Lines 576–604, proof lines 1106–1124, eqs. (20), (45) | Gács–Körner common information $C_{\mathrm{GK}}(X_K) = \max_Z H(Z)$ (with $f_i(X_i) = Z$ a.s.) $= L^\circ[\mathrm{Dis}_p(\bigcap_{i \in K} \mathcal{C}(X_i))]$, and $= L^\circ[\mathrm{Dis}(\bigcap_{i \in K} \mathcal{C}(X_i))]$ under full support ($\forall \omega,\, 0 < p(\omega)$) for $K \neq \varnothing$ | `supportPMF`, `supportVarContent`, `supportMaxDiscernible`, `gacsKornerSetoid`, `gacsKornerVar`, `gacsKornerCommonInfo`, `discernibleSetoid_support_interVarContent_eq_gacsKornerSetoid`, `discernibleSetoid_interVarContent_eq_ker_gacsKornerVar`, `supportVarContent_gacsKornerVar_eq_supportMaxDiscernible`, `varContent_gacsKornerVar_eq_maxDiscernible`, `gacsKornerCommonInfo_eq_interiorLossSet_supportMaxDiscernible`, `gacsKornerCommonInfo_eq_interiorLossSet_maxDiscernible`, `pmfShannonEntropyReal_le_gacsKornerCommonInfo`, `gacsKornerCommonInfo_eq_informationTheory_gacsKornerCommonInfo`, `gacsKornerCommonInfo_le_pmfMutualInfoReal`, `counterexample_theorem17_diagonalBoolPMF` | `CommonInformation.lean` | Verified (with `p.support` / full-support guard) | Defined via a.s. equality on `p.support` for $K \neq \varnothing$; matches `InformationTheory.gacsKornerCommonInfo`. See `## Formalization Notes` Item 5 for full support vs. `diagonalBoolPMF`. |
| Definition 18 | Lines 594–598 | Discernible subsets of $\Delta(\Omega)$ and uniqueness of the maximally discernible subset $\mathrm{Dis}(S) \subseteq S$ | `IsDiscernible`, `IsDiscernible.empty`, `IsDiscernible.union`, `discernibleSetoid`, `maxDiscernible`, `isDiscernible_maxDiscernible`, `maxDiscernible_subset`, `subset_maxDiscernible_of_isDiscernible`, `maxDiscernible_unique`, `IsSupportDiscernible`, `supportMaxDiscernible` | `CommonInformation.lean` | Verified | Lattice-theoretic proof on `Setoid Ω` and `Setoid p.support`. |
| Figure 4 | Lines 612–700 | Geometric 4-outcome example where $\mathrm{Dis}(\mathcal{C}(X) \cap \mathcal{C}(Y)) \subsetneq \mathcal{C}(X) \cap \mathcal{C}(Y)$ | `fig4VarX`, `fig4VarY`, `fig4VarZ`, `fig4_content_inter`, `fig4_maxDiscernible_inter`, `fig4_maxDiscernible_ssubset_inter`, `fig4_gacsKornerCommonInfo_eq` | `CommonInformation.lean` | Verified | Shows $\{2, 3\}, \{2, 3, 4\} \in (\mathcal{C}(X) \cap \mathcal{C}(Y)) \setminus \mathrm{Dis}(\mathcal{C}(X) \cap \mathcal{C}(Y))$ (written $\{1, 2\}, \{1, 2, 3\}$ in 0-indexed `Fin 4`) and evaluates $C_{\mathrm{GK}}$ under `PMF.uniformFintype (Fin 4)`. |
| Definitions 20 & 21 | Lines 706–736, eq. (21) | Variable quantities $f : \mathcal{P}_{\mathrm{fin}}(A) \to \mathbb{C}$ and logarithmically decomposable quantities $\mathcal{L}(A)$ | `VariableQuantity`, `contentFamilyMap`, `IsLogDecomposable`, `isLogDecomposable_jointSubsetEntropy`, `isLogDecomposable_coInformation`, `isLogDecomposable_gacsKornerCommonInfo`, `gacsKornerCommonInfo_logDecomposable_formula_of_pos`, `isLogDecomposable_gacsKornerCommonInfo_of_pos` | `CommonInformation.lean` | Verified | Proves logarithmic decomposability of joint Shannon entropy, co-information, and Gács–Körner common information (both unconditionally via $\mathrm{Dis}_p$ and with a single $p$-independent $f^*$ across all full-support $p$). |

## Formalization Notes

This section records five boundary, sign-exponent, and support-condition nuances in the compiled
source `main.tex` of Keenan J. A. Down and Pedro A. M. Mediano, *"A Logarithmic Decomposition for
Information"* (`arXiv:2305.07554v1`), together with their compiling counterexamples and sharp
repaired Lean 4 statements in `namespace Papers.arxiv_2305_07554`.

---

### 1. Lemma 8: Boundary Case $n = 1$

- **Source Location (`arXiv:2305.07554v1`)**: Section III, Lemma 8 (`main.tex`, lines 348–369,
  eq. 12) and Appendix proof (`main.tex`, lines 855–879, eqs. 22–23).
- **Note**: Equation (12) states
  $$L^\circ(p_1, \dots, p_n) = \sum_{k=1}^n (-1)^{n-k} \log(A_k)$$
  without an explicit lower bound on $n$. In the Appendix proof (eq. 23, lines 870–876), the
  identity $\sum_{k=1}^n (-1)^{n-k} f_k = 0$ with $f_k = \binom{n-1}{k-1}$ is used to deduce
  $\sum_{k=2}^n (-1)^{n-k} f_k = (-1)^n$. While
  $\sum_{k=1}^n (-1)^{n-k} \binom{n-1}{k-1} = (1 - 1)^{n-1} = 0$ holds for all $n \ge 2$, at
  $n = 1$ one has $(1 - 1)^0 = 1 \neq 0$. Consequently, for $n = 1$ the right-hand side of
  eq. (12) evaluates to $(-1)^0 \log(A_1) = \log(p_1^{p_1}) = p_1 \log p_1$ (e.g., at $p_1 = 1/2$,
  $-\frac{1}{2}\log 2 \neq 0$), whereas by Definition 5 (`main.tex`, line 305) $L^\circ(p_1) = 0$.
- **Lean Counterexample**:
  `Papers.arxiv_2305_07554.tupleInteriorLoss_one_ne_log_prodSigmaCard` in
  `Papers/arxiv_2305_07554/InteriorLoss.lean` (for $n = 1$ and $p_1 = 1/2 > 0$,
  $L^\circ(1/2) = 0 \neq \sum_{k=1}^1 (-1)^{1-k} \log(A_k) = -\frac{1}{2}\log 2$).
- **Formalized statement**:
  `Papers.arxiv_2305_07554.interiorLoss_eq_sum_alternating_log_prodSigmaCard` and
  `Papers.arxiv_2305_07554.tupleInteriorLoss_eq_sum_alternating_log_prodSigmaCard` in
  `Papers/arxiv_2305_07554/InteriorLoss.lean` (proving eq. (12) for all $n \ge 2$, together with
  `interiorLoss_singleton` / `tupleInteriorLoss_one` proving $L^\circ(p_1) = 0$ for $n = 1$).

---

### 2. Lemma 10: Boundary Case $n = 2$

- **Source Location (`arXiv:2305.07554v1`)**: Section III, Lemma 10 (`main.tex`, lines 382–390,
  eq. 14) and Appendix proof (`main.tex`, lines 913–932, eqs. 28–29).
- **Note**: Equation (14) states
  $$\lim_{x \to \infty} |L^\circ(p_1, \dots, p_{n-1}, x)| = |L^\circ(p_1, \dots, p_{n-1})|$$
  (proved in the Appendix via eq. 29, line 928:
  $\lim_{x \to \infty} L^\circ(p_1, \dots, p_{n-1}, x) = -L^\circ(p_1, \dots, p_{n-1})$) without
  an explicit lower bound on $n$. In the Appendix proof (`main.tex`, lines 923–925), Lemma 8 is
  applied to the $n - 1$ fixed arguments $\{p_1, \dots, p_{n-1}\}$ to identify the second sum
  $\sum_{k=1}^{n-1} (-1)^{n-k} \log(A_k)$ with $-L^\circ(p_1, \dots, p_{n-1})$, and eq. (23) is
  invoked to cancel the $x$-dependent terms in $\sum_{k=1}^n (-1)^{n-k} \log(B_k(x))$. Both steps
  require $n - 1 \ge 2$, i.e. $n \ge 3$. At $n = 2$, for any $p_1 > 0$,
  $$L^\circ(p_1, x) = (p_1 + x)\log(p_1 + x) - p_1 \log p_1 - x \log x \to +\infty \quad (x \to \infty),$$
  so $|L^\circ(p_1, x)| \to +\infty$, whereas $|L^\circ(p_1)| = 0$.
- **Lean Counterexample**:
  `Papers.arxiv_2305_07554.tendsto_tupleInteriorLoss_two_atTop` in
  `Papers/arxiv_2305_07554/AnalyticProperties.lean` (proving that for any $p_1 > 0$,
  $\lim_{x \to \infty} L^\circ(p_1, x) = +\infty$ while $|L^\circ(p_1)| = 0$).
- **Formalized statement**:
  `Papers.arxiv_2305_07554.tendsto_tupleInteriorLoss_snoc_atTop` and
  `Papers.arxiv_2305_07554.tendsto_abs_tupleInteriorLoss_snoc_atTop` in
  `Papers/arxiv_2305_07554/AnalyticProperties.lean` (proving both eq. (29) and eq. (14) for all
  $n \ge 3$, i.e., $n - 1 \ge 2$).

---

### 3. Theorem 11: Derivative Sign Exponent for $m \ge 1$ vs. $m = 0$

- **Source Location (`arXiv:2305.07554v1`)**: Section III, Theorem 11 (`main.tex`, lines 394–402,
  eq. 15) and Appendix proof (`main.tex`, lines 934–1029, eqs. 30–37).
- **Note**: Equation (15) writes a single sign factor $(-1)^{m+n}$ for both $m = 0$ and
  $m \ge 1$:
  $$(-1)^{m+n} \frac{\partial^m L^\circ}{\partial x^m}(x, p_2, \dots, p_n) \ge 0$$
  (and strict inequality $(-1)^n (-1)^m \frac{\partial^m L^\circ}{\partial x^m}(x, p_2, \dots,
  p_n) > 0$ in Appendix eq. 37, line 1024). As shown in the paper's own Appendix proof
  (eqs. 32–36, lines 967–1019), defining
  $E_n(x) = (-1)^n \frac{\partial L^\circ}{\partial x}(x, p_2, \dots, p_n)$ gives
  $E_2(x) = \log\frac{x + p_2}{x} > 0$, $E_n(x) = E_{n-1}(x) - E_{n-1}(x + p_n)$, and by induction
  (eq. 36, line 1018)
  $$(-1)^{m-1} \frac{\partial^{m-1} E_n}{\partial x^{m-1}}(x)
  = (-1)^{n + m - 1} \frac{\partial^m L^\circ}{\partial x^m}(x, p_2, \dots, p_n) > 0 \quad (m \ge 1).$$
  At $m = 0$, integrating $\frac{\partial L^\circ}{\partial x}$ from the boundary value
  $L^\circ(0, p_2, \dots, p_n) = 0$ (Lemma 9) over $x > 0$ preserves the sign of the first
  derivative ($m = 1$), so the sign factor at $m = 0$ is $(-1)^n$ rather than $(-1)^{n-1}$:
  specifically, $(-1)^n L^\circ(x, p_2, \dots, p_n) > 0$ (matching the paper's remark on line 404
  that the sign of logarithmic atoms alternates solely on the number of outcomes). Thus for
  $m \ge 1$ the positive quantity carries sign $(-1)^{n+m-1}$, whereas for $m = 0$ it carries
  sign $(-1)^n$.
- **Lean Counterexample**:
  `Papers.arxiv_2305_07554.counterexample_alternatingDerivatives_sign_m1_n2` in
  `Papers/arxiv_2305_07554/AnalyticProperties.lean` (at $n = 2$, $m = 1$, $x = 1 > 0$,
  $p_2 = 1 > 0$, one has
  $(-1)^{1+2} \frac{\partial L^\circ}{\partial x}(1, 1) = -\log 2 < 0$, contradicting
  $(-1)^{m+n} \frac{\partial^m L^\circ}{\partial x^m}(x, p_2) \ge 0$).
- **Formalized statement**:
  `Papers.arxiv_2305_07554.alternating_iteratedDeriv_tupleInteriorLoss_snoc`,
  `Papers.arxiv_2305_07554.alternating_iteratedDeriv_tupleInteriorLoss_cons`,
  `Papers.arxiv_2305_07554.alternating_sign_tupleInteriorLoss`, and
  `Papers.arxiv_2305_07554.alternating_iteratedDeriv_tupleInteriorLoss_unified` in
  `Papers/arxiv_2305_07554/AnalyticProperties.lean` (proving
  $(-1)^{n+m-1} \partial_x^m L^\circ(x, p_2, \dots, p_n) > 0$ for all $m \ge 1$ and
  $(-1)^n L^\circ(x, p_2, \dots, p_n) > 0$ for $m = 0$).

---

### 4. Corollary 12: Strict Inequality Requires $p_1, \dots, p_{n-1} > 0$

- **Source Location (`arXiv:2305.07554v1`)**: Section III, Corollary 12 (`main.tex`, lines 406–412,
  eq. 16) and Appendix proof (`main.tex`, lines 1031–1035).
- **Note**: Corollary 12 (eq. 16) states that for $p_1, \dots, p_{n-1}, \tau \in
  \mathbb{R}^+ \cup \{0\}$ (with $n \ge 3$),
  $$|L^\circ(p_1, \dots, p_{n-1}, \tau)| < |L^\circ(p_1, \dots, p_{n-1})|.$$
  When all $n - 1$ base arguments are strictly positive ($p_1, \dots, p_{n-1} > 0$) and
  $\tau \ge 0$, strict monotonicity in $\tau$ (Theorem 11) together with the asymptotic limit as
  $\tau \to \infty$ (Lemma 10) yields the strict inequality. However, if any base argument
  $p_i = 0$ ($1 \le i \le n - 1$), then by Lemma 9 both $L^\circ(p_1, \dots, p_{n-1}, \tau) = 0$
  and $L^\circ(p_1, \dots, p_{n-1}) = 0$, so equality holds.
- **Lean Counterexample**:
  `Papers.arxiv_2305_07554.counterexample_interiorMagnitude_strict_at_zero_arg` in
  `Papers/arxiv_2305_07554/AnalyticProperties.lean` (at $n = 3$ with $p = (0, 1)$ and $\tau = 1$,
  both sides equal $0$).
- **Formalized statement**:
  `Papers.arxiv_2305_07554.abs_tupleInteriorLoss_snoc_lt` (strict inequality `<` for
  $p_1, \dots, p_{n-1} > 0$ and $\tau \ge 0$, $n \ge 3$) and
  `Papers.arxiv_2305_07554.abs_tupleInteriorLoss_snoc_le` (non-strict inequality `≤` for all
  $p_1, \dots, p_{n-1}, \tau \ge 0$, $n \ge 3$) in
  `Papers/arxiv_2305_07554/AnalyticProperties.lean`.

---

### 5. Theorem 17 and Remark 19: Full-Support Assumption and Nonempty Index Set

- **Source Location (`arXiv:2305.07554v1`)**: Section IV.B, Definition 16 (`main.tex`, lines 576–582,
  eq. 20), Theorem 17 (`main.tex`, lines 586–589, proof lines 1106–1124, eq. 45), and Remark 19
  (`main.tex`, lines 602–604).
- **Note**: Definition 16 defines the Gács–Körner common information of a finite set of variables
  $X_1, \dots, X_r$ ($K \neq \varnothing$) as $C_{\mathrm{GK}}(X_K) = \max_Z H(Z)$ subject to
  $f_1(X_1) = \cdots = f_r(X_r) = Z$ (almost surely, i.e., on $p.\mathrm{support} = \{\omega \in
  \Omega : 0 < p(\omega)\}$). In the Appendix proof of Theorem 17 (eq. 45, lines 1110–1121), the
  paper treats $f_i(X_i(\omega)) = f_j(X_j(\omega))$ as holding pointwise for all $\omega \in \Omega$,
  which implicitly requires full support ($\forall \omega \in \Omega,\, 0 < p(\omega)$) as well as
  $K \neq \varnothing$. When zero-probability outcomes bridge positive-probability components—for
  example on $\Omega = \mathrm{Bool} \times \mathrm{Bool}$ under the diagonal distribution
  $p(0,0) = p(1,1) = 1/2$, $p(0,1) = p(1,0) = 0$ with $X_0 = \mathrm{fst}$ and $X_1 = \mathrm{snd}$—almost-sure
  equality on $p.\mathrm{support}$ gives $C_{\mathrm{GK}}(X_0; X_1) = \log 2$, whereas on all of
  $\Omega$ one has $\mathrm{Dis}(\mathcal{C}(X_0) \cap \mathcal{C}(X_1)) = \varnothing$ and
  $L^\circ[\mathrm{Dis}(\mathcal{C}(X_0) \cap \mathcal{C}(X_1))] = 0$.
- **Lean Counterexample**:
  `Papers.arxiv_2305_07554.counterexample_theorem17_diagonalBoolPMF` (together with
  `diagonalBoolPMF_gacsKornerVar_ne`, `diagonalBoolPMF_gacsKornerCommonInfo`, and
  `diagonalBoolPMF_maxDiscernible_interVarContent_eq_empty`) in
  `Papers/arxiv_2305_07554/CommonInformation.lean`.
- **Formalized statement**:
  `Papers.arxiv_2305_07554.gacsKornerSetoid`, `gacsKornerVar`, and `gacsKornerCommonInfo` are
  defined via $p.\mathrm{support}$ with `hK : K.Nonempty` (matching `InformationTheory.gacsKornerCommonInfo`
  in `gacsKornerCommonInfo_eq_informationTheory_gacsKornerCommonInfo` and achieving optimality over
  all almost-sure coarsenings in `pmfShannonEntropyReal_le_gacsKornerCommonInfo`). Theorem 17 and
  Remark 19 are proved both unconditionally in support-restricted form
  (`gacsKornerCommonInfo_eq_interiorLossSet_supportMaxDiscernible`) and in the paper's unfiltered
  form under full support (`gacsKornerCommonInfo_eq_interiorLossSet_maxDiscernible` assuming
  $\forall \omega,\, 0 < p(\omega)$ and $K \neq \varnothing$), and Section IV.C establishes both
  unconditional (`isLogDecomposable_gacsKornerCommonInfo`) and single-$f^*$ full-support
  logarithmic decomposability (`gacsKornerCommonInfo_logDecomposable_formula_of_pos`,
  `isLogDecomposable_gacsKornerCommonInfo_of_pos`).

## Source & Attribution

- **Title**: *A Logarithmic Decomposition for Information*
- **Authors**: Keenan J. A. Down, Pedro A. M. Mediano
- **Copyright**: Copyright © 2023 Keenan J. A. Down, Pedro A. M. Mediano (retained under the license below)
- **Source**: [`https://arxiv.org/abs/2305.07554`](https://arxiv.org/abs/2305.07554) (`arXiv:2305.07554v1`, submitted 12 May 2023)
- **License**: Creative Commons Attribution 4.0 International ([`CC BY 4.0`](https://creativecommons.org/licenses/by/4.0/); full legal code at [`https://creativecommons.org/licenses/by/4.0/legalcode`](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Pursuant to Section 5 of the `CC BY 4.0` license, the original work and this adaptation are provided "as-is" and "as-available", without representations or warranties of any kind.
- **Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2305_07554/` and `Papers/arxiv_2305_07554/` together with this `README.md` constitute an AI-generated formalization adapted from `arXiv:2305.07554v1` by translating the paper's mathematical definitions, statements, examples, and proofs into Lean 4.
- **Non-Endorsement Notice**: Nothing in this formalization constitutes or implies permission to assert or imply that the original authors or attribution parties endorse this adaptation or its use.
