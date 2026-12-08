# Formalization of `arXiv:2302.11099`: Harmonic-Arithmetic Index of (Molecular) Trees

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of Abeer M. Albalahi, Akbar Ali,
Abdulaziz M. Alanazi, Akhlaq A. Bhatti, and Amjad E. Hamza, *Harmonic-Arithmetic Index of
(Molecular) Trees* (`arXiv:2302.11099`, staged source
`CM-Template.tex`).

## Formalization Notes

Statement discrepancies and formalization notes observed in
`CM-Template.tex`
(Abeer M. Albalahi, Akbar Ali, Abdulaziz M. Alanazi, Akhlaq A. Bhatti, and Amjad E. Hamza,
*Harmonic-Arithmetic Index of (Molecular) Trees*,
[`arXiv:2302.11099`](https://arxiv.org/abs/2302.11099); staged `SOURCE_LICENSE.txt` records
`arXiv ID: 2302.11099` and `Publication Date: 2023-02-21` without an explicit `vN` version suffix)
are documented below together with exact compiled-source locations, mathematical explanations,
compiling Lean 4 counterexamples under standard Lean axioms, and sharp amended theorems.

---

### 1. Maximization Claim in Corollary 2.1 (, Section 2, lines 326–328)

1. **Source location**: `arXiv:2302.11099`, `CM-Template.tex`,
   Section 2, `\begin{corollary}` (lines 326–328).
2. **Source statement**:
   > For every fixed integer $n \ge 4$, among all connected graphs with $n$ vertices, only the
   > regular graphs and the star graph $S_n$ attain the largest and least values of the HA index,
   > respectively.
3. **Mathematical explanation**:
   In the proof of Theorem 2.1 (line 290), each edge $vw \in E(G)$ satisfies
   \[
     \frac{4 d_v d_w}{(d_v + d_w)^2} \le 1,
   \]
   with equality if and only if $d_v = d_w$. Summing over $vw \in E(G)$ gives $HA(G) \le |E(G)|$,
   with equality for a connected graph $G$ if and only if $G$ is regular. However, $|E(G)|$ is
   not constant across connected graphs of order $n$: instead $|E(G)| \le \binom{n}{2}$, with
   equality if and only if $G$ is the complete graph $K_n$.

   Consequently, for every $n \ge 4$, the $2$-regular connected cycle graph $C_n$ (`cycleGraph n`)
   satisfies
   \[
     HA(C_n) = n < \frac{n(n - 1)}{2} = HA(K_n),
   \]
   so non-complete regular connected graphs do not attain the maximum HA index among connected
   graphs of order $n$. Moreover, for $n = 4$, the connected *non-regular* graph
   `SimpleGraph.diamondGraph` ($K_4 - e$, obtained by deleting a single edge from $K_4$, with
   degree sequence $(3, 3, 2, 2)$) has
   \[
     HA(\mathrm{diamondGraph}) = 1 \cdot 1 + 4 \cdot \frac{24}{25} = \frac{121}{25} = 4.84 > 4 = HA(C_4),
   \]
   showing that a connected regular graph need not even exceed all connected non-regular graphs of
   the same order. Meanwhile, the minimization half of Corollary 2.1—that $S_n$ uniquely attains
   the minimum $4(1 - 1/n)^2$ among all connected graphs of order $n$—holds as stated.
4. **Compiling Lean counterexamples** ([`ErrataCounterexamples.lean`](Papers/arxiv_2302_11099/ErrataCounterexamples.lean)):
   - `cycleGraph_connected_regular_lt_top`: for all $n \ge 4$, `cycleGraph n` is connected and
     regular on `Fin n`, `(⊤ : SimpleGraph (Fin n))` is connected, and
     `harmonicArithmeticIndex (cycleGraph n) < harmonicArithmeticIndex (⊤ : SimpleGraph (Fin n))`.
   - `not_forall_connected_regular_attains_max_ha` and `not_connected_iff_regular_attains_max_ha`:
     universal refutations of the literal regularity maximization claim for every $n \ge 4$.
   - `not_isRegular_diamondGraph`, `harmonicArithmeticIndex_diamondGraph`,
     `harmonicArithmeticIndex_cycleGraph_four_lt_diamondGraph`, and
     `exists_connected_nonregular_ha_gt_cycleGraph_four`: explicit connected non-regular witness
     `SimpleGraph.diamondGraph` ($K_4 - e$) on `Fin 4` with `HA(diamondGraph) = 121 / 25 > 4 = HA(C_4)`.
5. **Sharp amended theorems** ([`TreeExtremals.lean`](Papers/arxiv_2302_11099/TreeExtremals.lean)):
   - `harmonicArithmeticIndex_eq_card_edgeFinset_iff_isRegular_of_connected`: for a connected finite
     simple graph $G$, $HA(G) = |E(G)|$ holds if and only if $G$ is regular.
   - `harmonicArithmeticIndex_le_top`, `harmonicArithmeticIndex_eq_top_iff`,
     `connected_harmonicArithmeticIndex_bounds_and_extremals`, and
     `connected_isMax_harmonicArithmeticIndex_iff`: among all connected graphs on $n$ vertices,
     $HA(G) \le \binom{n}{2}$ with equality if and only if $G = K_n$ (`⊤`).

---

### 2. Cubic-Mean BID Factor for the $3$-Sombor Index (Section 1, line 247)

1. **Source location**: `arXiv:2302.11099`, `CM-Template.tex`,
   Section 1, bullet list of mean-based BID indices, line 247.
2. **Source statement**:
   > If one takes $\phi(d_v, d_w)$ as the cubic mean of $d_v$ and $d_w$ then `(eq-BID-0009)` gives
   > $SO_3(G) / \sqrt{2}$, where $SO_3$ is a particular case of the $p$-Sombor index.
3. **Mathematical explanation**:
   For $SO_3(G) = \sum_{vw \in E(G)} (d_v^3 + d_w^3)^{1/3}$ (Réti, Došlić, and Ali, *Contrib. Math.*
   **3** (2021) 11–18, cited as `[Reti-21]`), the cubic mean of $d_v$ and $d_w$ is
   \[
     \left(\frac{d_v^3 + d_w^3}{2}\right)^{1/3} = \frac{(d_v^3 + d_w^3)^{1/3}}{2^{1/3}},
   \]
   so the exact constant denominator is $2^{1/3}$ rather than $\sqrt{2} = 2^{1/2}$. On the
   connected graph $K_2$ (`⊤ : SimpleGraph (Fin 2)`), both vertices have degree $1$, so the
   cubic-mean BID index equals $1$ whereas $SO_3(K_2) / \sqrt{2} = 2^{1/3} / \sqrt{2} \ne 1$.
4. **Compiling Lean counterexample** ([`ErrataCounterexamples.lean`](Papers/arxiv_2302_11099/ErrataCounterexamples.lean)):
   - `bid_cubicMean_top_fin_two_ne_cubicSombor_div_sqrt_two`: proves `(⊤ : SimpleGraph (Fin 2))`
     is connected and its cubic-mean BID index does not equal `cubicSomborIndex (⊤ : SimpleGraph (Fin 2)) / Real.sqrt 2`.
5. **Amended identity** ([`Defs.lean`](Papers/arxiv_2302_11099/Defs.lean)):
   - `bid_cubicMean_eq_cubicSombor_div_cbrt_two`: proves
     `bidIndex G (fun x y ↦ cubicMean x y) ... = cubicSomborIndex G / (2 : ℝ) ^ ((1 : ℝ) / 3)`
     for every finite simple graph $G$.

---

### 3. Formalization Notes

- **Standing nontriviality hypotheses**: In `CM-Template.tex` (line 344), a "non-trivial molecular
  tree" means $|V(T)| \ge 2$ for `(MT-Eq-2)` and `(MT-Eq-3)` (`molecularTree_sum_degreeCount`,
  `molecularTree_sum_mul_degreeCount`), while `(MT-Eq-5)` and `(MT-Eq-7)` omit the $m_{1,1}$ term
  and therefore require $|V(T)| \ge 3$ (`Connected.edgeDegreeCount_one_one_eq_zero`,
  `molecularTree_harmonicArithmeticIndex_eq_add_gammaHA`; the general formula retaining
  $\frac{18}{25} m_{1,1}$ for all $|V(T)| \ge 2$ is also proved in
  `molecularTree_harmonicArithmeticIndex_eq_general`). Similarly, `isMolecularTree_pathGraph`
  requires $n \ge 1$ so that `Fin n` is nonempty and `pathGraph n` is connected.
- **Uniqueness of exceptional small-order minimizers ($n = 6, 7, 10$)**: Although the external
  figure files `Fig-1.pdf`, `Fig-2.pdf`, and `Fig-3.pdf` are not included in the arXiv source
  archive, the proof in `CM-Template.tex` (lines 492, 502, 517) explicitly records the
  degree-count and edge-degree-count constraints characterizing the trees in Figure 1(a)–(c),
  which uniquely determine `minMolecularTreeSix`, `minMolecularTreeSeven`, and
  `minMolecularTreeTen` up to graph isomorphism (`MolecularSmallOrders.lean`).

## Source & Attribution

- **Title**: *Harmonic-Arithmetic Index of (Molecular) Trees*
- **Author(s)**: Abeer M. Albalahi, Akbar Ali, Abdulaziz M. Alanazi, Akhlaq A. Bhatti, Amjad E. Hamza
- **Copyright**: Copyright © 2023 Abeer M. Albalahi, Akbar Ali, Abdulaziz M. Alanazi, Akhlaq A. Bhatti, Amjad E. Hamza (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.11099 (`arXiv:2302.11099v2`, submitted 2023-02-21; `arXiv math.CO (2023)`; staged `SOURCE_LICENSE.txt` records `arXiv ID: 2302.11099` and `Publication Date: 2023-02-21` without a separate `vN` version suffix or `arxiv_metadata.json`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules ([`Papers/arxiv_2302_11099/`](Papers/arxiv_2302_11099/) and `Papers/arxiv_2302_11099/*.lean`) and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Mathematical Overview

For a finite simple graph $G = (V, E)$, a bond-incident-degree (BID) index has the form
\[
  BID_\phi(G) = \sum_{vw \in E(G)} \phi(d_v, d_w),
\]
where $\phi$ is a symmetric function of the vertex degrees. Taking $\phi(d_v, d_w)$ to be the ratio
of the harmonic mean $\frac{2 d_v d_w}{d_v + d_w}$ to the arithmetic mean $\frac{d_v + d_w}{2}$
yields the **harmonic-arithmetic (HA) index**:
\[
  HA(G) = \sum_{vw \in E(G)} \frac{4 d_v d_w}{(d_v + d_w)^2}.
\]
A **molecular tree** is a finite tree whose maximum vertex degree does not exceed $4$.

The paper establishes:
1. **Mean-ratio identities for BID indices (Sections 1 & 3):** expressing classical degree-based
   indices ($M_1/2$, $R_{1/2}$, $2 \cdot ISI$, $SO/\sqrt{2}$, $SO_3/2^{1/3}$, $AG$, $GA$, $SDD$,
   and modified $SDD$) via basic means and their ratios.
2. **Monotonicity of $\Phi(x) = \frac{4x}{(x+1)^2}$ (Lemma 2.1):** $\Phi$ is strictly decreasing on
   $[1, \infty)$.
3. **Extremal trees, connected graphs, and molecular trees (Theorem 2.1, Corollary 2.1, Corollary 2.2):**
   - Among all trees of order $n \ge 4$, the star $S_n$ and path $P_n$ uniquely minimize and
     maximize $HA$, with values $4(1 - 1/n)^2$ and $n - 11/9$, respectively.
   - Among all connected graphs of order $n \ge 4$, $S_n$ uniquely minimizes $HA$, while $HA(G) \le |E(G)|$
     holds with equality iff $G$ is regular and the sharp maximum $\binom{n}{2}$ is uniquely attained
     by the complete graph $K_n$ (see `## Formalization Notes` regarding Corollary 2.1).
   - Among all molecular trees of order $n > 3$, $P_n$ uniquely maximizes $HA$ (and for $n \le 5$,
     $S_n$ is a molecular tree and uniquely minimizes $HA$).
4. **Degree equations and excess bound for molecular trees (`(MT-Eq-1)`–`(MT-Eq-7)`, Lemma 2.2):**
   for any molecular tree $T$ of order $n \ge 3$,
   \[
     HA(T) = \frac{19n - 31}{25} + \Gamma_{HA}(T),
   \]
   where $\Gamma_{HA}(T) \ge 0$ is a positive linear combination of the seven edge-degree counts
   $m_{1,2}, m_{1,3}, m_{2,2}, m_{2,3}, m_{2,4}, m_{3,3}, m_{3,4}$, and $\Gamma_{HA}(T) > 8/225$
   whenever $\max\{m_{1,2}, m_{1,3}, m_{2,2}, m_{3,3}, m_{2,3}\} \ge 1$ or $(n_3 \ge 1 \text{ and } n_2 \ge 3)$.
5. **Minimum HA molecular trees for all $n \ge 6$ (Theorem 2.2):**
   - For $n \equiv 0 \pmod{3}$ with $n \ne 6$: minimum is $\frac{19n - 31}{25} + \frac{4}{225}$,
     attained iff $n_3 = 0$, $n_2 = 1$, and the unique degree-$2$ vertex has two degree-$4$ neighbors.
   - For $n \equiv 1 \pmod{3}$ with $n \notin \{7, 10\}$: minimum is $\frac{19n - 31}{25} + \frac{8}{225}$,
     attained iff $n_3 = 0$, $n_2 = 2$, and both degree-$2$ vertices have two degree-$4$ neighbors.
   - For $n \equiv 2 \pmod{3}$: minimum is $\frac{19n - 31}{25}$, attained iff $n_2 = n_3 = 0$.
   - For the exceptional orders $n = 6, 7, 10$: unique minimizers up to isomorphism with values
     $832/225$, $10779/2450$, and $32091/4900$, respectively.

---

## Formalization Scope

- **Proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):**
  Every compiled mathematical definition, identity, lemma, theorem, corollary, existential
  construction, and counterexample in `arXiv:2302.11099` is proved unconditionally under standard
  Lean axioms, with zero custom axioms and zero `sorry`s.
- **Unbundled figure graphics and empirical remarks:**
  - The external figure files `Fig-1.pdf`, `Fig-2.pdf`, and `Fig-3.pdf` referenced in
    `CM-Template.tex` (lines 443, 483, 496) are not present in the arXiv source bundle; however,
    the proof text in `CM-Template.tex` (lines 492, 502, 517) specifies the exact degree-count and
    edge-degree-count constraints for $n = 6, 7, 10$, which uniquely determine the three extremal
    trees up to graph isomorphism (`minMolecularTreeSix`, `minMolecularTreeSeven`,
    `minMolecularTreeTen`) and all dichotomy inequalities.
  - The empirical correlation coefficients between the ISSD / HA indices and experimental entropy
    and acentric factor values for octane isomers cited in Section 3 (lines 527–530) are
    non-mathematical data remarks outside formalization scope.
- **Statement discrepancies:**
  Two compiled-source discrepancies (the maximization part of Corollary 2.1 for regular graphs, and
  the $SO_3(G) / \sqrt{2}$ vs $SO_3(G) / 2^{1/3}$ factor on line 247) are refuted via compiling
  Lean counterexamples and accompanied by sharp amended theorems; see `## Formalization Notes`.

---

## Module Guide

| Paper Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sections 1 & 3, Lemma 2.1, `(MT-Eq-6)` | [`Defs.lean`](Papers/arxiv_2302_11099/Defs.lean) | `bidIndex`, `cubicSomborIndex`, `bid_sdd_eq_symmetricDivisionIndex`, `symmetricDivisionIndex_eq_four_mul_am_div_hm_sub`, `modifiedSddIndex`, `harmonicArithmeticWeight`, `harmonicArithmeticIndex`, `IsMolecularTree`, `gammaHA`, `phi`, `strictAntiOn_phi` |
| Section 2: Theorem 2.1, Corollary 2.1, Corollary 2.2 | [`TreeExtremals.lean`](Papers/arxiv_2302_11099/TreeExtremals.lean) | `harmonicArithmeticIndex_starGraph`, `harmonicArithmeticIndex_pathGraph`, `tree_harmonicArithmeticIndex_bounds_and_extremals`, `tree_isMin_harmonicArithmeticIndex_iff`, `tree_isMax_harmonicArithmeticIndex_iff`, `harmonicArithmeticIndex_eq_card_edgeFinset_iff_isRegular_of_connected`, `connected_harmonicArithmeticIndex_bounds_and_extremals`, `molecularTree_isMax_harmonicArithmeticIndex_iff`, `molecularTree_harmonicArithmeticIndex_eq_min_iff_of_le_five` |
| Section 2: Equations `(MT-Eq-1)`–`(MT-Eq-7)` and Lemma 2.2 | [`DegreeEquations.lean`](Papers/arxiv_2302_11099/DegreeEquations.lean) | `sum_edgeDegreeCount_erase_add_two_mul_self`, `molecularTree_sum_degreeCount`, `molecularTree_sum_mul_degreeCount`, `Connected.edgeDegreeCount_one_one_eq_zero`, `molecularTree_harmonicArithmeticIndex_eq_sum_edgeDegreeCount`, `molecularTree_harmonicArithmeticIndex_eq_general`, `molecularTree_harmonicArithmeticIndex_eq_add_gammaHA`, `gammaHA_gt_eight_div_225_of_off_pos_or_deg_three_two` |
| Section 2: Theorem 2.2, Parts (i)–(iii) (general $n \ge 6$) | [`MolecularMinimum.lean`](Papers/arxiv_2302_11099/MolecularMinimum.lean) | `IsMinMolecularTreeModZero`, `IsMinMolecularTreeModOne`, `IsMinMolecularTreeModTwo`, `molecularTree_mod_zero_harmonicArithmeticIndex_ge`, `molecularTree_mod_zero_harmonicArithmeticIndex_eq_iff`, `molecularTree_mod_one_harmonicArithmeticIndex_ge`, `molecularTree_mod_one_harmonicArithmeticIndex_eq_iff`, `molecularTree_mod_two_harmonicArithmeticIndex_ge`, `molecularTree_mod_two_harmonicArithmeticIndex_eq_iff`, `exists_isMinMolecularTreeModZero`, `exists_isMinMolecularTreeModOne`, `exists_isMinMolecularTreeModTwo`, `molecularTree_mod_zero_isMin_iff`, `molecularTree_mod_one_isMin_iff`, `molecularTree_mod_two_isMin_iff` |
| Section 2: Theorem 2.2, exceptional orders $n = 6, 7, 10$ & unified classification | [`MolecularSmallOrders.lean`](Papers/arxiv_2302_11099/MolecularSmallOrders.lean) | `minMolecularTreeSix`, `minMolecularTreeSeven`, `minMolecularTreeTen`, `molecularTree_six_isMin_iff`, `molecularTree_seven_isMin_iff`, `molecularTree_ten_isMin_iff`, `molecularTree_min_harmonicArithmeticIndex_classification`, `exists_min_molecularTree` |
| Statement discrepancies & counterexamples | [`ErrataCounterexamples.lean`](Papers/arxiv_2302_11099/ErrataCounterexamples.lean) | `cycleGraph_connected_regular_lt_top`, `not_forall_connected_regular_attains_max_ha`, `not_connected_iff_regular_attains_max_ha`, `not_isRegular_diamondGraph`, `harmonicArithmeticIndex_diamondGraph`, `harmonicArithmeticIndex_cycleGraph_four_lt_diamondGraph`, `bid_cubicMean_top_fin_two_ne_cubicSombor_div_sqrt_two` |
| Paper umbrella | [`Papers/arxiv_2302_11099/`](Papers/arxiv_2302_11099/) | Re-exports all modules for `arXiv:2302.11099` |
