# Formalization of `arXiv:2301.02400v1`: Direct Construction of Optimal 2D-ZCACS

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gobinda Ghosh, Sudhan Majhi, and Shubhabrata Paul, *"A Direct
Construction of Optimal 2D-ZCACS with Flexible Array Size and Large Set Size"*
(`arXiv:2301.02400v1`), verified under **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s and zero custom axioms.

**Upfront Scope Notice (Refuted Claims & Valid Regime):** Two key unrestricted claims in the
source preprint — **Lemma 3** (`sn-article.tex:336-342`) and **Theorem 1**
(`sn-article.tex:448-451`), together with their parameter
specializations in **Remarks 1, 3 ($s \ge 1$), 4, 5 ($r_j \ge 2$), and 6 ($b \ge 1$)** — are
**false as stated** whenever any prime base $p_i \ge 2$ or $q_j \ge 2$ has exponent $k_i \ge 2$ or
$r_j \ge 2$. Both off-zero-lag vanishing and the set-size formula hold unconditionally for all
$k_i, r_j \ge 1$, while the zero-lag orthogonality, 2D-CCC, 2D-ZCACS, and optimality conclusions
hold **if and only if** $(\forall i,\, p_i = 1 \lor k_i = 1) \land (\forall j,\, q_j = 1 \lor r_j = 1)$.
This repository proves all sound results, provides sharp repairs for **Lemma 2** and
**Example 1**, proves the positive unit-exponent theorems for Lemma 3, Theorem 1, Remark 2, and
Remark 3 ($s = 0$), and ships explicit standard-Lean-axioms disproofs (and joint standing-hypothesis
witnesses) for every refuted claim. See [Formalization Notes](#formalization-notes) for mathematical details.

## Source & Attribution

- **Title**: *A Direct Construction of Optimal 2D-ZCACS with Flexible Array Size and Large Set Size*
- **Author(s)**: Gobinda Ghosh, Sudhan Majhi, Shubhabrata Paul
- **Copyright**: Copyright © 2023 Gobinda Ghosh, Sudhan Majhi, Shubhabrata Paul (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.02400 (`arXiv:2301.02400v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Shared Mathematical Foundations (`PaperLib`)

Reusable two-dimensional array correlation, 2D-CCC, 2D-ZCACS, Das–Majhi set-size bounds, and
2D block-modulation infrastructure were placed in:

* `PaperLib.InformationTheory.ComplementaryCode.ArrayCorrelation2D` —
  `Matrix.aperiodicCrossCorr2D`, `Matrix.aperiodicAutoCorr2D`, `InformationTheory.codeCrossCorr2D`,
  `InformationTheory.IsCompleteComplementaryCode2D`, `InformationTheory.IsZCACS2D`,
  `InformationTheory.IsOptimalZCACS2D`, `InformationTheory.rowArraysToMatrix`, 1D-ZCCS flattening
  equivalences, and the Das–Majhi bound (`InformationTheory.card_mul_zcz_le_of_isZCACS2D`,
  `InformationTheory.isOptimalZCACS2D_of_dvd`).
* `PaperLib.InformationTheory.ComplementaryCode.BlockModulation2D` —
  `Matrix.blockModArray2D`, exact 4-term shifted 2D aperiodic correlation splitting lemmas, and the
  block-modulation 2D-ZCACS lifting theorems (`InformationTheory.isZCACS2D_blockModArray2D_of_isCCC2D`,
  `InformationTheory.isOptimalZCACS2D_blockModArray2D_of_isCCC2D`).

## Module Map (`Papers/arxiv_2301_02400/`)

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2301_02400/` | Top-level re-export of all paper modules |
| `Defs.lean` | Roots $\omega_n$, phase matrices, radix/mixed-radix bijections, MVFs $f, a_t^\theta, M^{\mathbf{c},\mathbf{d}}, b_t^{\theta,\mathbf{c},\mathbf{d}}$, array families $\mathbf{A}^t, \Omega_t^{\mathbf{c},\mathbf{d}}, S$, and block-modulation equivalence |
| `DigitActions.lean` | Shift-invariant coordinate decomposition lemmas and radix carry-free steps |
| `PhaseDiffs.lean` | Telescoping MVF phase-difference formulas under nonzero 2D shifts |
| `PathOrbits.lean` | Single-axis and mixed-radix involution/orbit cancellations along $\pi_i$- and $\sigma_j$-paths |
| `OffZeroLag.lean` | Unconditional proof of off-zero-lag vanishing (`cccArrayA_codeCrossCorr2D_of_ne_zero`) for all $k_i, r_j \ge 1$ |
| `Lemmas.lean` | Lemma 1 (`lemma1_set_size_bound`, `lemma1_divisible_optimality_iff`), Lemma 2 counterexample and repair (`lemma2_literal_counterexample`, `lemma2_literal_false`, `lemma2_repaired`, `lemma2_repaired_lt`), and Lemma 3 exact zero-lag formula, unit-exponent 2D-CCC proof, and disproof for exponents $\ge 2$ |
| `MainTheorem.lean` | Outer Frobenius orthogonality (`outerWeightMatrix_ortho`), unconditional off-zero-lag ZCZ (`proposedFamilyS_codeCrossCorr2D_of_ne_zero`), Theorem 1 positive unit-exponent proof (`theorem1_unit_regime_isZCACS2D`, `theorem1_unit_regime_isOptimalZCACS2D`), and disproof for exponents $\ge 2$ |
| `ExamplesAndRemarks.lean` | Example 1 literal disproofs (both defects) and repaired optimality (`example1_repaired_isOptimalZCACS2D`), plus full proofs/refutations for Remarks 1–6 |

## Formalization Notes

This section records mathematical discrepancies identified during the Lean 4 formalization of
Gobinda Ghosh, Sudhan Majhi, and Shubhabrata Paul, *"A Direct Construction of Optimal 2D-ZCACS
with Flexible Array Size and Large Set Size"* (`arXiv:2301.02400v1`,
`sn-article.tex`). All counterexamples and disproofs below are
machine-checked under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) using
genuine canonical parameters satisfying every standing assumption in Sections 2–3 of the source
paper.

---

### 1. Lemma 2 (`sn-article.tex:274-280`) — Missing Non-Divisibility Hypothesis

* **Source claim (`arXiv:2301.02400v1`, `sn-article.tex:274-280`)**:
  "Let $t$ and $t'$ be two non-negative integers, where $t \neq t'$, and $p$ is a prime number.
  Then $\sum_{j=0}^{p-1} \omega_p^{(t - t') j} = 0$."
* **Discrepancy**: The non-divisibility hypothesis $p \nmid (t - t')$ (or the range restriction
  $0 \le t, t' < p$) is omitted. Whenever $t \equiv t' \pmod p$ with $t \neq t'$, every summand
  equals $1$, so the sum is $p \neq 0$.
* **Lean counterexample & disproof (`Lemmas.lean`)**:
  - `Papers.arxiv_2301_02400.lemma2_literal_counterexample` exhibits $p = 2$, $t = 0$, $t' = 2$,
    showing the sum equals $2 \neq 0$.
  - `Papers.arxiv_2301_02400.lemma2_literal_false` formally negates the literal universal claim.
* **Sharp repair**:
  - `Papers.arxiv_2301_02400.lemma2_repaired`: for any integer $p \ge 2$ and $t, t' \in \mathbb{Z}$
    satisfying $p \nmid (t - t')$, $\sum_{j=0}^{p-1} \omega_p^{(t - t') j} = 0$.
  - `Papers.arxiv_2301_02400.lemma2_repaired_lt`: for any $p > 0$ and distinct $t, t' < p$,
    $\sum_{j=0}^{p-1} \omega_p^{(t - t') j} = 0$.

---

### 2. Lemma 3 (`sn-article.tex:336-342`) — Zero-Lag Collision for Exponents $\ge 2$

* **Source claim (`arXiv:2301.02400v1`, `sn-article.tex:336-342`)**:
  For $k_i, r_j \ge 1$ (`sn-article.tex:323`), $m_i, n_j \ge 1$ (`sn-article.tex:240`), $p_i$ prime
  or $1$, $q_j$ prime, and $0 \le d_{i,e}, c_{j,o}, d_\theta < \lambda$, the ordered array family
  $\{\mathbf{A}^t : t \in T\}$ is claimed to form an $(\alpha, \alpha, m, n)$-2D-CCC, where
  $\alpha = \prod_{i=1}^a p_i^{k_i} \prod_{j=1}^b q_j^{r_j}$ and $x_i < p_i^{k_i}$,
  $y_j < q_j^{r_j}$.
* **Discrepancy**: In the phase definition (9) (`aFun`, `sn-article.tex:325-333`), the code
  coordinates $x_i$ and $y_j$ enter only multiplied by
  $\frac{\lambda}{p_i} \gamma_{i, \pi_i(m_i)}$ and $\frac{\lambda}{q_j} \mu_{j, \sigma_j(n_j)}$.
  Consequently, at zero shift $(\tau_1, \tau_2) = (0, 0)$, the difference $a_t^\theta - a_{t'}^\theta$
  depends only on $x_i - x'_i \pmod{p_i}$ and $y_j - y'_j \pmod{q_j}$:
  $$\mathcal{C}(\mathbf{A}^t, \mathbf{A}^{t'})(0, 0) =
  \begin{cases}
    \alpha m n, & \text{if } p_i \mid (x_i - x'_i) \text{ and } q_j \mid (y_j - y'_j)
      \text{ for all } i, j,\\
    0, & \text{otherwise.}
  \end{cases}$$
  Whenever any prime base $p_{i_0} \ge 2$ has $k_{i_0} \ge 2$ or any prime base $q_{j_0} \ge 2$
  has $r_{j_0} \ge 2$, distinct parameters $t \neq t'$ (e.g. $y_{j_0} = 0$ and $y'_{j_0} = q_{j_0}
  < q_{j_0}^{r_{j_0}}$) satisfy $q_{j_0} \mid (y_{j_0} - y'_{j_0})$ and collide at zero lag with
  $\mathcal{C}(\mathbf{A}^t, \mathbf{A}^{t'})(0, 0) = \alpha m n \neq 0$.
* **Exact Lean characterization & disproof (`OffZeroLag.lean`, `Lemmas.lean`)**:
  - Off-zero-lag vanishing holds unconditionally for all $k_i, r_j \ge 1$
    (`Papers.arxiv_2301_02400.cccArrayA_codeCrossCorr2D_of_ne_zero`).
  - Zero-lag formula: `Papers.arxiv_2301_02400.cccArrayA_codeCrossCorr2D_zero`.
  - Valid unit-exponent regime: `Papers.arxiv_2301_02400.lemma3_unit_regime_isCompleteComplementaryCode2D`
    proves the 2D-CCC property whenever $(\forall i,\, p_i = 1 \lor k_i = 1) \land
    (\forall j,\, q_j = 1 \lor r_j = 1)$.
  - Exponent $\ge 2$ disproofs: `Papers.arxiv_2301_02400.cccArrayA_collision_of_exponent_ge_two`,
    `Papers.arxiv_2301_02400.lemma3_disproof_of_exponent_ge_two`,
    `Papers.arxiv_2301_02400.lemma3_literal_false`, and joint non-vacuity witness
    `Papers.arxiv_2301_02400.lemma3_standing_hypotheses_nonvacuous`.
* **Minor domain note**: `sn-article.tex:341` writes "$k_i, m_i, n_j, r_j$ are non-negative
  integers", whereas Section 2 (`sn-article.tex:240,323`) explicitly requires positive integers
  $m_i, n_j, k_i, r_j \ge 1$.

---

### 3. Theorem 1 (`sn-article.tex:448-451`) — Inherited Zero-Lag Collision for Exponents $\ge 2$

* **Source claim (`arXiv:2301.02400v1`, `sn-article.tex:448-451`)**:
  For all $k_i, r_j, m_i, n_j \ge 1$, the outer family
  $S = \{\Omega_t^{\mathbf{c},\mathbf{d}}\}$ is claimed to form a
  $2\text{D}\text{-}(\alpha_1, z_1 \times z_2)\text{-}\mathrm{ZCACS}_\alpha^{l_1 \times l_2}$
  (and to be optimal by Remark 4).
* **Discrepancy**: In Subcase $(t \neq t')$ (`sn-article.tex:494-504`), the proof invokes Lemma 3 to
  assert $\mathcal{C}(\mathbf{A}^t, \mathbf{A}^{t'})(0, 0) = 0$. Whenever $2 \le p_{i_0} \land 2 \le
  k_{i_0}$ or $2 \le q_{j_0} \land 2 \le r_{j_0}$, choosing equal outer weights $(\mathbf{c},
  \mathbf{d}) = (\mathbf{c}', \mathbf{d}')$ and colliding $t \neq t'$ yields zero-lag
  cross-correlation $\mathcal{C}(\Omega_t^{\mathbf{c},\mathbf{d}},
  \Omega_{t'}^{\mathbf{c},\mathbf{d}})(0, 0) = \alpha l_1 l_2 \neq 0$, violating the 2D-ZCACS
  condition.
* **Exact Lean characterization & disproof (`MainTheorem.lean`)**:
  - Unconditional off-zero-lag ZCZ: `Papers.arxiv_2301_02400.proposedFamilyS_codeCrossCorr2D_of_ne_zero`.
  - Exact zero-lag formula: `Papers.arxiv_2301_02400.proposedFamilyS_codeCrossCorr2D_zero`.
  - Valid unit-exponent regime: `Papers.arxiv_2301_02400.theorem1_unit_regime_isZCACS2D` and
    `Papers.arxiv_2301_02400.theorem1_unit_regime_isOptimalZCACS2D`.
  - Exponent $\ge 2$ disproofs: `Papers.arxiv_2301_02400.proposedFamilyS_collision_of_exponent_ge_two`,
    `Papers.arxiv_2301_02400.theorem1_disproof_of_exponent_ge_two`,
    `Papers.arxiv_2301_02400.theorem1_literal_false`, and joint non-vacuity witness
    `Papers.arxiv_2301_02400.theorem1_standing_hypotheses_nonvacuous`.
* **Additional proof-step notes**:
  - `sn-article.tex:477`: omitted primes on $\gamma'_{i'}$ and $\mu'_{j'}$ (printed as
    $\gamma_{i'}$ and $\mu_{j'}$) in the expression for $D$.
  - `sn-article.tex:373`: minor subscript typo $\mu_{i,l}$ instead of $\mu_{j,l}$.

---

### 4. Example 1 (`sn-article.tex:701-740`) — Printed Parameter and Index Typos

* **Source claim (`arXiv:2301.02400v1`, `sn-article.tex:701-740`)**:
  Constructs a $2\text{D}\text{-}(36, 4 \times 9)\text{-}\mathrm{ZCACS}_6^{12 \times 18}$ with
  $p_1 = 2, m_1 = 2, k_1 = 1, q_1 = 3, n_1 = 2, r_1 = 1, p'_1 = 3, q'_1 = 2$.
* **Discrepancies in the printed formula**:
  1. **Swapped outer bounds (`sn-article.tex:717,737`)**: the text prints $0 \le c_1 < p'_1 = 2$ and
     $0 \le d_1 < q'_1 = 3$ (and $0 \le c_1 \le 1, 0 \le d_1 \le 2$), reversing $p'_1 = 3$ and
     $q'_1 = 2$ from `sn-article.tex:702`. With the literal range $d_1 \in \{0, 1, 2\}$ and phase
     term $3 d_1 \mu'_1$ modulo $\delta = 6$, $(x_1, y_1, c_1, d_1) = (0, 0, 0, 0)$ and
     $(0, 0, 0, 2)$ have identical array entries and collide at zero lag with cross-correlation
     $1296 \neq 0$ (`Papers.arxiv_2301_02400.example1_literal_zero_lag_collision`).
  2. **Duplicated variable in phase expression (`sn-article.tex:726`)**: the text prints
     $b_t^{\theta,\mathbf{c},\mathbf{d}} = M^{\mathbf{c},\mathbf{d}} + 3\gamma_{1,2} r_1 +
     2\mu_{1,2} s_1 + 3\gamma_{1,1} x_1 + 2\mu_{1,2} y_1$, repeating $\mu_{1,2}$ instead of using
     $\mu_{1,1}$ in the last term (for $\sigma_1 = (0\; 1)$, $\sigma_1(2) = 1$, so the terminal
     digit is $\mu_{1,1}$). This breaks off-zero-lag orthogonality at $(\tau_1, \tau_2) = (0, 1)$
     between $(0, 0, 0, 0)$ and $(0, 2, 0, 0)$
     (`Papers.arxiv_2301_02400.example1_literal_off_zero_lag_nonzero`).
* **Lean disproof & repair (`ExamplesAndRemarks.lean`)**:
  - `Papers.arxiv_2301_02400.example1_literal_not_isZCACS2D` refutes the literal printed family.
  - `Papers.arxiv_2301_02400.example1RepairedS` uses $0 \le c_1 < 3$, $0 \le d_1 < 2$, and
    $2 \mu_{1,1} y_1$; `Papers.arxiv_2301_02400.example1_repaired_isOptimalZCACS2D` proves it is
    an optimal $2\text{D}\text{-}(36, 4 \times 9)\text{-}\mathrm{ZCACS}_6^{12 \times 18}$.

---

### 5. Remarks 1, 3 ($s \ge 1$), 4, 5 ($r_j \ge 2$), 6 ($b \ge 1$), Table 1, and Abstract

* **Remark 1 (`sn-article.tex:763-764`)**: claims Theorem 1 with $a=1, p_1=1, a'=1, p'_1=1, b=1,
  q_1=2, r_1 \ge 2$ gives an optimal 1D-ZCCS. Refuted for all $r_1 \ge 2$ by
  `Papers.arxiv_2301_02400.remark1_false`.
* **Remark 3 (`sn-article.tex:771-774`)**: takes $q_1 = 2, r_1 = s + 1$ with $b' = l < m$ and
  $n_1 = m - l$. Valid at $s = 0$ (`Papers.arxiv_2301_02400.remark3_of_s_eq_zero`), and refuted
  for all $s \ge 1$ (`Papers.arxiv_2301_02400.remark3_false_of_s_ge_one`).
* **Remark 4 (`sn-article.tex:775-777`)**: the set-size equality in (4) holds for all positive
  parameters (`Papers.arxiv_2301_02400.remark4_cardinality_eq`), while 2D-ZCACS optimality
  holds iff $(\forall i,\, p_i = 1 \lor k_i = 1) \land (\forall j,\, q_j = 1 \lor r_j = 1)$
  (`Papers.arxiv_2301_02400.remark4_optimality_iff`).
* **Remark 5 (`sn-article.tex:778-781`)**: the $a=a'=1, p_1=p'_1=1$ 1D-ZCCS specialization is
  optimal iff $\forall j,\, r_j = 1$ (`Papers.arxiv_2301_02400.remark5_optimal_1DZCCS_iff`),
  failing whenever any prime $q_j$ has exponent $r_j \ge 2$.
* **Remark 6 (`sn-article.tex:782-784`)**: taking $r_1 = \dots = r_b = 2$ gives set size
  $2 \prod_{j=1}^b q_j^2$ (`Papers.arxiv_2301_02400.remark6_setSize_eq`), but fails the 2D-ZCACS
  property whenever $b \ge 1$ (`Papers.arxiv_2301_02400.remark6_false_of_pos`). Note also the
  symbol typo $t_j \ge 1$ for $r_j \ge 1$ in `sn-article.tex:783` (and in Abstract
  `sn-article.tex:171`), and *Thm 2* for Theorem 1 in Table 1 (`sn-article.tex:757`).

Downstream results not formalized (depend on Lemma 3 and Theorem 1 outside the unit-exponent
regime): positive 2D-CCC claims for `cccArrayA` when some prime base has exponent $\ge 2$,
positive 2D-ZCACS and optimality claims for `proposedFamilyS` in Theorem 1, Remarks 1, 3
($s \ge 1$), 4, 5 ($r_j \ge 2$), 6 ($b \ge 1$) outside the unit-exponent regime, and the
*Thm 2* summary row in Table 1 (`sn-article.tex:757`).
