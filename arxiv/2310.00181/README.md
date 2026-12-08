# Formalization of `arXiv:2310.00181`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Finite groups with integer harmonic mean of element orders** (`arXiv:2310.00181`), proving all compiled mathematical statements in Sections 1 and 2 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero external megatheorem axioms.

## Source & Attribution

- **Title**: *Finite groups with integer harmonic mean of element orders*
- **Author(s)**: Iulia Cătălina Pleşca, Marius Tărnăuceanu
- **Copyright**: Copyright © 2023 Iulia Cătălina Pleşca, Marius Tărnăuceanu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.00181 (`arXiv:2310.00181v1`); DOI: https://doi.org/10.1142/s0219498825500835; Journal of Algebra and Its Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

For a finite group $G$, the reciprocal element-order sum and harmonic mean of element orders are

$$m(G) = \sum_{x \in G} \frac{1}{\mathrm{ord}(x)}, \qquad h_m(G) = \frac{|G|}{m(G)}.$$

All compiled results from Sections 1–2 of `main.tex` are formalized:

- **Core API & inequalities** ([`Basic.lean`](Papers/arxiv_2310_00181/Basic.lean)): `harmonicMean`, `cyclicHarmonicMean`, all five parts of Proposition 2.1 and the corresponding inequalities/equalities for $h_m$ (Proposition 2.2), finite nilpotent Sylow reduction (`harmonicMean_eq_prod_sylow_of_isNilpotent`), counterexamples and sharp repairs for Lemma 2.3, and direct unconditional proofs of the Remark lower bounds (`harmonicMean_ge_minFac`, `harmonicMean_ge_minFac_sharp`).
- **$p$-group & dihedral classifications** ([`PGroupClassification.lean`](Papers/arxiv_2310_00181/PGroupClassification.lean)): classification of finite $p$-groups with $h_m(G) \in \mathbb{N}$ (Theorem 2.4), uniqueness of $D_8$ among non-cyclic $p$-groups (Corollary 2.5) and among dihedral groups (Proposition 2.6, including an elementary direct closure of case $\alpha = 3$), coprime direct products, and the non-nilpotent example $\mathrm{SL}(2, 3) \times C_{7^7}$ with $h_m = 24 \cdot 7^5$.
- **Low-value classifications & sharp minimum** ([`LowValues.lean`](Papers/arxiv_2310_00181/LowValues.lean)): $h_m(G) = 1$ iff $G$ is trivial, $h_m(G) = 2$ iff $G \cong C_4$ or $G \cong D_8$ (Theorem 2.7), classification of $h_m(G) \le 2$ as $C_2^n$, $C_3$, $S_3$, $C_4$, and $D_8$ (Theorem 2.8), and the sharp lower bound $h_m(G) \ge 4/3$ for nontrivial finite groups attained uniquely at $C_2$.
- **Value $h_m(G) = 3$** ([`ValueThree.lean`](Papers/arxiv_2310_00181/ValueThree.lean)): non-existence of odd-order (Proposition 2.9) or nilpotent (Proposition 2.10) finite groups with $h_m(G) = 3$, explicit realization $h_m(Q_{12}) = 3$ (`QuaternionGroup 3`, matching `SmallGroup(12, 1)`), and exact minimality showing $h_m(G) \ne 3$ for all finite groups of order strictly less than $12$.

(The open research questions `main.tex:77-79` and `main.tex:430-432` are not claims and carry no theorem obligations.)

## Source Notes & Repairs

- **Lemma 2.3 (`main.tex:126-150`)**: As documented in [Formalization Notes](#formalization-notes), the literal lower bound using $p = \mathrm{minFac}(|G|)$ fails on $S_3$ and $C_{10}$, and equality holds on $C_6$ which is not a $2$-group. Both the $p$-group formula and the greatest-prime-divisor lower bound with equality characterization are proved in [`Basic.lean`](Papers/arxiv_2310_00181/Basic.lean), and the downstream bound $|C(G)| \ge |G| - 1$ for $h_m(G) \le 2$ is established directly in [`LowValues.lean`](Papers/arxiv_2310_00181/LowValues.lean).
- **Trivial-group convention (`main.tex:159-161, 336-338`)**: Theorem 2.4 uses $s \in \mathbb{N}^*$ assuming $G \ne 1$, and Theorem 2.8 states nontrivial finite groups while writing $C_2^n$ with $n \in \mathbb{N}$. Both `[Nontrivial G]` ($1 \le s$, $1 \le n$) and unrestricted ($s, n \in \mathbb{N}$) versions are formalized cleanly.
- **Nilpotent $h_m(G) = 3$ proof completion (`main.tex:425`)**: When a factor $G_1 \cong C_2$ occurs, $h_m(G_1) = 4/3$ yields $h_m(G_2) = 9/4 > 2$ rather than $< 2$. [`ValueThree.lean`](Papers/arxiv_2310_00181/ValueThree.lean) closes this step directly by proving $h_m(P) \ne 9/4$ for every finite $p$-group $P$.

## Module Map

- [`Papers/arxiv_2310_00181/`](Papers/arxiv_2310_00181/): top-level umbrella re-exporting all paper modules.
- [`Basic.lean`](Papers/arxiv_2310_00181/Basic.lean): core definitions, Proposition 2.1 (`propm`), Proposition 2.2 (`h_m` properties), Lemma 2.3 counterexamples and repairs, Remark bounds.
- [`PGroupClassification.lean`](Papers/arxiv_2310_00181/PGroupClassification.lean): Theorem 2.4, Corollary 2.5 ($D_8$ among non-cyclic $p$-groups), Proposition 2.6 ($D_8$ among dihedral groups), product constructions, $\mathrm{SL}(2, 3) \times C_{7^7}$.
- [`LowValues.lean`](Papers/arxiv_2310_00181/LowValues.lean): $h_m = 1$, Theorem 2.7 ($h_m = 2$), Theorem 2.8 ($h_m \le 2$ and minimum $4/3$).
- [`ValueThree.lean`](Papers/arxiv_2310_00181/ValueThree.lean): Propositions 2.9–2.10 (odd-order and nilpotent impossibility of $h_m = 3$), `QuaternionGroup 3` witness, and minimality of order $12$.
- [Formalization Notes](#formalization-notes): detailed erratum and repair record for Lemma 2.3.

## Upstream `PaperLib` Modules Used

- `PaperLib.GroupTheory.ElementOrderSum.InvOrderSum`: reciprocal element-order sum `Monoid.invOrderSum`, `Nat.cyclicInvOrderSum`, and Proposition 2.1 foundations.
- `PaperLib.GroupTheory.Order.CyclicSubgroups`: cyclic subgroup counts `Group.cyclicSubgroups`, `Group.cyclicSubgroupsOfOrder`, and counts for $C_n$, $D_{2n}$, $Q_{2^n}$, and $SD_{2^n}$.
- `PaperLib.GroupTheory.PGroup.CyclicCongruenceOdd`, `PaperLib.GroupTheory.PGroup.CyclicCongruenceTwo`, `PaperLib.GroupTheory.PGroup.MaximalClassTwo`: Kulakoff/Miller and Berkovich cyclic-subgroup congruences and maximal-class $2$-group classification.
- `PaperLib.GroupTheory.SpecificGroups.Dihedral`, `PaperLib.GroupTheory.SpecificGroups.Quaternion`, `PaperLib.GroupTheory.SpecificGroups.Semidihedral`: structural properties of $D_{2n}$, $Q_{4n}$, and $SD_k$.

## Build & Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2310_00181
lake exe axioms --module Papers.arxiv_2310_00181
```

## Formalization Notes

Source audited: Iulia Cătălina Pleşca and Marius Tărnăuceanu, *Finite groups with integer harmonic mean of element orders*, `arXiv:2310.00181` (`main.tex`, DOI `10.1142/s0219498825500835`).

### 1. Lemma 2.3 (equation (2), `main.tex:126-150`)

### Compiled statement

Lemma 2.3 (`main.tex:126-132`) states that for a finite group $G$, $C(G) = \{H \le G \mid H \text{ cyclic}\}$, and $p$ the smallest prime divisor of $|G|$,

$$h_m(G) \ge \frac{p |G|}{(p - 1)|C(G)| + 1},$$

with equality if and only if $G$ is a $p$-group.

### Discrepancy

In the proof (`main.tex:144`), every prime divisor $q \mid d_i$ satisfies $q \ge p$, so $1 - \frac{1}{q} \ge 1 - \frac{1}{p}$ rather than $\le 1 - \frac{1}{p}$. Consequently, $\frac{\varphi(d_i)}{d_i} = \prod_{q \mid d_i} (1 - 1/q)$ is bounded *below* by $\frac{p-1}{p}$ whenever $d_i$ has a single prime factor, and can exceed $\frac{p-1}{p}$ for composite $d_i$, reversing the inequality needed to deduce $m(G) \le \frac{(p-1)|C(G)| + 1}{p}$. Furthermore, equality can hold in equation (2) for groups that are not $p$-groups.

### Formal counterexamples (proved under standard Lean axioms)

All three counterexamples satisfy all standing hypotheses of Lemma 2.3 and are formally proved in [`Papers/arxiv_2310_00181/Basic.lean`](Papers/arxiv_2310_00181/Basic.lean):

- `Papers.arxiv_2310_00181.lemma_2_3_counterexample_perm_fin_three`: for $G = S_3$ (`Equiv.Perm (Fin 3)`), $|S_3| = 6$, $p = \mathrm{minFac}(6) = 2$, $|C(S_3)| = 5$, and $m(S_3) = 19/6$, so
  $$h_m(S_3) = \frac{36}{19} < 2 = \frac{2 \cdot 6}{(2 - 1) \cdot 5 + 1}.$$
- `Papers.arxiv_2310_00181.lemma_2_3_counterexample_cyclic_ten`: for $G = C_{10}$ (`Multiplicative (ZMod 10)`), $|C_{10}| = 10$, $p = \mathrm{minFac}(10) = 2$, $|C(C_{10})| = 4$, and $m(C_{10}) = 27/10$, so
  $$h_m(C_{10}) = \frac{100}{27} < 4 = \frac{2 \cdot 10}{(2 - 1) \cdot 4 + 1}.$$
- `Papers.arxiv_2310_00181.lemma_2_3_equality_counterexample_cyclic_six`: for $G = C_6$ (`Multiplicative (ZMod 6)`), $|C_6| = 6$, $p = \mathrm{minFac}(6) = 2$, $|C(C_6)| = 4$, and $m(C_6) = 5/2$, so equality holds:
  $$h_m(C_6) = \frac{12}{5} = \frac{2 \cdot 6}{(2 - 1) \cdot 4 + 1},$$
  even though $C_6$ is not a $2$-group.

### Sharp repairs and downstream resolution

Both intended conclusions remain valid under sharp hypotheses and are proved in full in [`Papers/arxiv_2310_00181/Basic.lean`](Papers/arxiv_2310_00181/Basic.lean):

1. **$p$-group identity** (`Papers.arxiv_2310_00181.harmonicMean_eq_of_isPGroup`): for any prime $p$ and any finite $p$-group $G$,
   $$h_m(G) = \frac{p |G|}{(p - 1)|C(G)| + 1}.$$
2. **Greatest prime divisor lower bound and equality criterion** (`Papers.arxiv_2310_00181.harmonicMean_ge_of_maxPrimeFac`, `Papers.arxiv_2310_00181.harmonicMean_eq_maxPrimeFac_iff`): for any nontrivial finite group $G$ with greatest prime divisor $q = \mathrm{maxPrimeFac}(|G|)$,
   $$h_m(G) \ge \frac{q |G|}{(q - 1)|C(G)| + 1},$$
   with equality if and only if $G$ is a $q$-group.
3. **Section 2 Remark bound** (`main.tex:152-155`): the inequality $h_m(G) \ge \frac{p|G|}{(p-1)|G| + 1}$ for $p = \mathrm{minFac}(|G|)$ holds unconditionally (since $o(x) \ge p$ for all $x \ne 1$) and is proved directly (`Papers.arxiv_2310_00181.harmonicMean_ge_minFac`, along with the sharper form `harmonicMean_ge_minFac_sharp`).
4. **Downstream results (`main.tex:298-376`)**: the inequality $|C(G)| \ge |G| - 1$ used in Theorem 2.7 and Theorem 2.8 holds validly whenever $h_m(G) \le 2$ and is proved directly from an exact cyclic-subgroup-order decomposition of $|G|/2 - m(G)$ in [`Papers/arxiv_2310_00181/LowValues.lean`](Papers/arxiv_2310_00181/LowValues.lean) (`natCard_le_natCard_cyclicSubgroups_add_one_of_harmonicMean_le_two`), completing all downstream theorems under standard Lean axioms.
