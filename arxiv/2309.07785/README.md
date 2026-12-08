# A Bijective Proof of an Identity of Berkovich and Uncu

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Aritram Dhar and Avi Mukhopadhyay, *"A bijective proof of an identity of
Berkovich and Uncu"* (`arXiv:2309.07785v3`, 2023-09-14).

## Formalization Notes

The notes below record a statement discrepancy encountered while formalizing Aritram Dhar and Avi
Mukhopadhyay, *"A bijective proof of an identity of Berkovich and Uncu"*, `arXiv:2309.07785v3`
(`BerkovichUncu_Bijective.tex`, 2023-09-14), together with the
corresponding Lean counterexamples and amended statements.

### 1. Section 3, Lemma 3.2 (, lines 237–255 of `arXiv:2309.07785v3`)

- **Source location**: `BerkovichUncu_Bijective.tex`,
  Section 3, lines 236–255 ( and Case I / Case II setup in the proof of
  Theorem 3.1, ), in version `arXiv:2309.07785v3`.
- **Source statement**: For $\pi_d \in \mathcal{D}_{n, k}^{N, \nu}$ with shifted column-length
  sequence $c(\pi_d) = \{c_1, \dots, c_{\lambda_1}\}$, the proof writes that there exists
  $0 \le a \le r$ with $\sum_{i=1}^a (-1)^i c_i = \sum_{i=1}^{\lambda_1} (-1)^i c_i$ so that
  $\Delta := \{c_{a+1}, \dots, c_{\lambda_1}\} \in \mathcal{S}_{a, b}$ for some $b \ge 1$, and
  Lemma 3.2 states
  $$a = a(\Delta) = \begin{cases} -2k & \text{if } k \le 0, \\ 2k - 1 & \text{if } k > 0, \end{cases}$$
  subsequently writing $\iota|_{\mathcal{D}_{n, k}^{N, \nu}}: \mathcal{D}_{n, k}^{N, \nu} \to
  \{T_m\} \times \mathcal{S}_{m, b}$ where $m = -2k$ ($k \le 0$) or $m = 2k - 1$ ($k > 0$).
- **Note**: The proof of Lemma 3.2 accurately computes the unique staircase
  prefix length $m \in \{0, \dots, r\}$ satisfying
  $\sum_{i=1}^m (-1)^i c_i = \sum_{i=1}^{\lambda_1} (-1)^i c_i$, namely $m = -2k$ when $k \le 0$
  and $m = 2k - 1$ when $k > 0$. However, as recalled earlier in Section 2.3 (lines 220–225,
  citing Fu and Tang, *Discrete Math.* **343** (2020), 111650, Lemma 3.1), a pair
  $(T_m, \Delta) = \iota(\pi_d)$ in the image of $\iota$ falls into three mutually exclusive cases
  rather than always having $\Delta \in \mathcal{S}_{m, b}$:
  1. $m < r$ (`m < S.numRows`), in which case $c_{m+1} = m + 1$ and $\Delta \in \mathcal{S}_{m, r - m}$
     has $a(\Delta) = m$;
  2. $r = m < \lambda_1$ (`S.numRows = m < S.rowLen 0`), in which case $1 \le c_{m+1} \le m$ and
     $\Delta \in \mathcal{S}_{c_{m+1} - 1, 1}$ has $a(\Delta) = c_{m+1} - 1 \le m - 1 < m$ and
     $b(\Delta) = 1$; or
  3. $r = m = \lambda_1$ (`S.rowLen 0 = m`), in which case $\pi_d = (m, m - 1, \dots, 1)$ is a
     staircase partition of size $n = T_m = 2k^2 - k$ and $\Delta = \varepsilon$ is empty.
- **Lean counterexamples on genuine carriers (`Papers/arxiv_2309_07785/BerkovichUncu.lean`)**:
  - `Papers.arxiv_2309_07785.relka_counterexample_pos` ($k > 0$): Take $n = 3$, $k = 1$, $N = 2$,
    $\nu = 0$, and $\pi_d = (3) \in \mathcal{D}_{3, 1}^{2, 0}$ ($n > 0$, $\mathrm{BG}(\pi_d) = 1$,
    $l(\pi_d) = 3 \le 2N + \nu = 4$). Its shifted Young diagram has column-length sequence
    $c(\pi_d) = [1, 1, 1]$, staircase prefix length $m = 1 = 2k - 1$, and non-empty tail
    $\Delta = [1, 1] \in \mathcal{S}_{0, 1}$, giving $a(\Delta) = 0 \ne 2k - 1 = 1$.
  - `Papers.arxiv_2309_07785.relka_counterexample_neg` ($k \le 0$): Take $n = 7$, $k = -1$,
    $N = 2$, $\nu = 0$, and $\pi_d = (4, 3) \in \mathcal{D}_{7, -1}^{2, 0}$ ($n > 0$,
    $\mathrm{BG}(\pi_d) = -1$, $l(\pi_d) = 4 \le 2N + \nu = 4$). Its shifted Young diagram has
    column-length sequence $c(\pi_d) = [1, 2, 2, 2]$, staircase prefix length $m = 2 = -2k$, and
    non-empty tail $\Delta = [2, 2] \in \mathcal{S}_{1, 1}$, giving
    $a(\Delta) = 1 \ne -2k = 2$.
- **Amended statements and impact on Theorem 3.1**:
  - `Papers.arxiv_2309_07785.iotaPrefix_eq_of_bgRank` proves the prefix-length formula
    `iotaPrefix S = if k ≤ 0 then (-2 * k).toNat else (2 * k - 1).toNat` for all strict partitions
    of BG-rank $k$.
  - `Papers.arxiv_2309_07785.repaired_relka_trichotomy` proves the sharp three-case classification
    of `iotaTail S`, and `Papers.arxiv_2309_07785.seqParamA_iotaTail_eq_of_lt_numRows` proves that
    $a(\Delta) = m$ holds whenever $m < \#(\pi_d)$.
  - Combining the disjoint partition decomposition
    $\mathrm{YoungDiagram} = \{\bot\} \sqcup \bigsqcup_{a' < m} \mathcal{P}_{a', 1} \sqcup
    \bigsqcup_{b \ge 1} \mathcal{P}_{m, b}$ (`Papers.arxiv_2309_07785.iotaFiberEquivDiagram`) with
    Fu–Tang's bijection $\phi_a : \mathcal{S}_{a, b} \simeq \mathcal{P}_{a, b}$ yields the full
    bijections `psiMinusEquiv`, `psiPlusEquiv`, `psiPlusConjEquiv`, `berkovichUncuBijection`, and
    `berkovichUncuBoxEquiv`, so Theorem 3.1
    (`Papers.arxiv_2309_07785.card_strictPartitions_bgRank_eq_card_partitions`) and Berkovich and
    Uncu's identity (`Papers.arxiv_2309_07785.strictBgGenPoly_two_mul_add`) hold in full
    generality without any extra hypotheses.

## Source & Attribution

- **Title**: *A bijective proof of an identity of Berkovich and Uncu*
- **Author(s)**: Aritram Dhar, Avi Mukhopadhyay
- **Copyright**: Copyright © 2023 Aritram Dhar, Avi Mukhopadhyay (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07785 (`arXiv:2309.07785v3`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, theorems, worked examples, and $q$-series identities in Sections 1–5 of
`arXiv:2309.07785v3` are formalized and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with zero `sorry`s, zero imported megatheorems, and zero
conditional or open-conjecture hypotheses:

- **Section 1 (Introduction, Remark 1, and Equations (1.1)–(1.3))**: BG-rank and Vandervelde's
  characteristic $\chi(\pi) = -\mathrm{BG}(\pi)$, $2$-residue Ferrers diagram identity
  $\mathrm{BG}(\pi) = r_0 - r_1$, Figure 1 benchmark `(10, 7, 4, 2)`, Gaussian $q$-binomial box
  enumeration and its $m \to \infty$ analytic limit (Remark 1), Berkovich–Uncu's bounded
  strict-partition identity
  $$B_{2N+\nu}(k, q) = q^{2k^2 - k} \begin{bmatrix} 2N + \nu \\ N + k \end{bmatrix}_{q^2}$$
  (Equation (1.1)), its $N \to \infty$ complex analytic limit
  $\sum_{n=0}^\infty p_k^d(n) q^n = q^{2k^2-k} / (q^2; q^2)_\infty$ for $\lvert q \rvert < 1$ and
  formal power series counterpart (Equation (1.2)), and Vandervelde's $k = 0$ identity
  (Equation (1.3)).
- **Section 2 (Fu and Tang's Bijection)**: Fu–Tang $(a, b)$-sequences $\mathcal{S}_{a, b}$,
  Example 2.2, Chu's $a$-Durfee rectangles and target classes $\mathcal{P}_{a, b}$, labeled block
  diagram geometry (Figure 2), Fu–Tang's weight-halving bijection
  $\phi_a : \mathcal{S}_{a, b} \simeq \mathcal{P}_{a, b}$ with $|\Delta| = 2|\phi_a(\Delta)|$
  (Theorem 2.5, Remark 2, Figure 3), shifted Young diagram column-length sequences (Figure 4), and
  Fu–Tang's strict-partition map $\iota : \mathcal{D} \to \mathcal{T} \times \mathcal{S}$ with its
  exact three-case image characterization.
- **Section 3 (Bijective Proof of Berkovich and Uncu's Identity)**: Exact staircase prefix formula
  $m = -2k$ ($k \le 0$) and $m = 2k - 1$ ($k > 0$), sharp three-case tail decomposition repairing
  Lemma 3.2 (see `## Formalization Notes`), block-index bound (Lemma 3.3), explicit bounded
  bijections $\psi_-$, $\psi_+$, $\psi_+^\ast$, `berkovichUncuBijection`, and
  `berkovichUncuBoxEquiv`, and Theorem 3.1 equating $|\mathcal{D}_{n, k}^{N, \nu}|$ with
  $|\mathcal{P}_{(n - 2k^2 + k)/2,\, N + \nu - k,\, N + k}|$ for all $N, n \in \mathbb{N}$,
  $\nu \in \{0, 1\}$, and $k \in \mathbb{Z}$.
- **Section 4 (Worked Examples)**: Full forward and inverse formalizations of Examples 4.1–4.4,
  including parameter recovery from $2k^2 - k = T_a$, block-sum sequence reconstruction, and exact
  bijection inversion.
- **Section 5 (Concluding Remarks)**: Items (1) and (2) state open directions for future study
  rather than formal claims; Item (3) states Equations (5.1), (5.2), and (5.3), all three of which
  are proved both as formal power series / ring identities over arbitrary commutative rings and as
  convergent analytic identities over $\mathbb{C}$ for $\lvert q \rvert < 1$ (via the bounded
  $2$-core / $2$-quotient decomposition for ordinary partitions and BG-rank fiber summation for
  strict partitions).

## Module Layout

| File | Paper Sections | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_07785/` | Umbrella | Re-exports all seven modules under `namespace Papers.arxiv_2309_07785` |
| `Papers/arxiv_2309_07785/BgRank.lean` | §1, §2.3 | `bgRank`, `partitionBgRank`, `vanderveldeChar`, `bgRank_eq_residueCount_sub`, `fig1Diagram`, `bgTriangularIndexEquiv`, `shiftedEquivValidColSeq`, `sum_alt_colLen_eq_neg_bgRank`, `fig4Shifted` |
| `Papers/arxiv_2309_07785/ABSequences.lean` | §2.1, §2.2 | `seqAltSum`, `IsABSequence`, `ABSequence`, `IsFuTangSequence`, `example_s21_isABSequence`, `durfeeRectHeight`, `IsInPab`, `PabPartition`, `cellBlockEquiv`, `doublyCoveredCount` |
| `Papers/arxiv_2309_07785/BlockBijection.lean` | §2.2, §3 | `diagramBlockCount`, `lastBlockIndex`, `phiMap`, `phiInv`, `phiEquiv`, `sum_eq_two_mul_card_phiEquiv`, `evenBlockCount`, `example_fig3_rowLens` |
| `Papers/arxiv_2309_07785/BerkovichUncu.lean` | §2.3, §3 | `existsUnique_altPrefix`, `iotaMap`, `iotaEquiv`, `fuTangStrictEquiv`, `iotaPrefix_eq_of_bgRank`, `relka_counterexample_pos`, `relka_counterexample_neg`, `repaired_relka_trichotomy`, `lastBlockIndex_le_rowLen_sub`, `psiMinusEquiv`, `psiPlusEquiv`, `psiPlusConjEquiv`, `berkovichUncuBijection`, `berkovichUncuBoxEquiv`, `card_strictPartitions_bgRank_eq_card_partitions` |
| `Papers/arxiv_2309_07785/WorkedExamples.lean` | §4 (–) | `eg1Strict`, `eg1_psiPlus_rowLens`, `eg1_psiPlus_symm`, `eg2Strict`, `eg2_psiMinus_rowLens`, `eg2_psiMinus_symm`, `eg3Strict`, `eg3_psiMinus_rowLens`, `eg3_psiMinus_symm`, `eg4Strict`, `eg4_psiPlus_rowLens`, `eg4_psiPlus_symm` |
| `Papers/arxiv_2309_07785/OrdinaryBgSeries.lean` | §1, §5 | `qBinomZ_eq_qPochhammer_div`, `rmk1_box_generating_poly`, `rmk1_partition_powerSeries`, `rmk1_tendsto_qBinom`, `ordinaryBgBoundedEquiv`, `ordinaryBgPowerSeries_two_mul_add`, `tsum_ordinaryBg_two_mul_add_eq_div`, `sum_inv_qPochhammer_sq_eq_inv_qPochhammer` |
| `Papers/arxiv_2309_07785/StrictBgSeries.lean` | §1 (–), §5 | `strictBgCount`, `strictBgGenPoly`, `strictBgGenPoly_two_mul_add`, `strictBgGenPoly_two_mul_add_zpow`, `hasSum_strictBgCount`, `tsum_strictBgCount`, `tendsto_strictBgGenPoly_atTop`, `tsum_strictBgCount_zero`, `sum_qBinom_two_mul_add_eq_qPochhammer_neg`, `sum_qBinomZ_zpow_eq_qPochhammer_neg` |
