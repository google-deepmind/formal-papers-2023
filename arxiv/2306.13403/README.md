# Formalization of *Sumsets and entropy revisited* (`arXiv:2306.13403v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All references below are to the formalized manuscript `GMT-2026-revision.tex` (*Sumsets and entropy revisited* by Ben Green, Freddie Manners, and Terence Tao, `arXiv:2306.13403v3`). Every theorem, proposition, lemma, and corollary in `arXiv:2306.13403v3` holds verbatim as stated and is proved without weakening.

### Active Proof-Step Note for `arXiv:2306.13403v3`

#### 1. Lower bound on $d_{\mathrm{ent}}(U_H, U_{H'})$ for $H \neq H'$ in the proof of Proposition 1.3

- **Source location**: `GMT-2026-revision.tex`, Section 5, final paragraph of the proof of Proposition 1.3 (near Eq. (5.26)).
- **Note**: The text states that if $H \neq H'$, then $H + H'$ properly contains both $H$ and $H'$, hence $|H + H'| \ge 2\max(|H|, |H'|)$ and $d_{\mathrm{ent}}(U_H, U_{H'}) \ge \log 2$. When one subgroup is strictly contained in the other (e.g., $H' < H$), $H + H' = H$ equals the larger subgroup, so $|H + H'| = \max(|H|, |H'|)$ and the sharp lower bound is $d_{\mathrm{ent}}(U_H, U_{H'}) \ge \frac{1}{2}\log 2$.
- **Lean counterexample**: [`Papers.arxiv_2306_13403.counterexample_prop13_subgroup_dist_lt_log_two`](Papers/arxiv_2306_13403/ErrataCounterexamples.lean) takes $G = \mathbb{Z}/2\mathbb{Z}$, $H = \top$, and $H' = \bot$, giving $H \neq H'$ and $d_{\mathrm{ent}}(U_H, U_{H'}) = \frac{1}{2}\log 2 < \log 2$.
- **Amended argument**: The sharp lower bound $\frac{1}{2}\log 2 \le d_{\mathrm{ent}}(U_H, U_{H'})$ for all finite $H \neq H'$ is proved in `half_log_two_le_entropicRuzsaDist_subgroups` inside [`Papers/arxiv_2306_13403/SmallEntropicDoubling.lean`](Papers/arxiv_2306_13403/SmallEntropicDoubling.lean), which still contradicts $d_{\mathrm{ent}}(U_H, U_{H'}) \le 25\,\varepsilon_0$ and leaves Proposition 1.3 verbatim intact.

### Historical Notes for `arXiv:2306.13403v2` (Already Resolved in `arXiv:2306.13403v3`)

The companion modules [`ErrataCounterexamples.lean`](Papers/arxiv_2306_13403/ErrataCounterexamples.lean) and [`ErrataLemma31.lean`](Papers/arxiv_2306_13403/ErrataLemma31.lean) also retain compiling Lean counterexamples for four intermediate discrepancies that appeared in the earlier `arXiv:2306.13403v2` preprint and have already been resolved by the authors in `arXiv:2306.13403v3` (`GMT-2026-revision.tex`):

1. **Independence assumption in Appendix A, Eq. (A.18)** *(formerly Eq. (A.16) in v2; resolved in v3)*:
   - In `arXiv:2306.13403v2`, $X, Y, Z$ were introduced as "(not necessarily independent)" before asserting $\mathbf{H}(Z - Y) - \mathbf{H}(Y) \le \sum_z p_Z(z)\, D_{\mathrm{KL}}(z - Y \Vert X)$. In `GMT-2026-revision.tex` (v3), the authors added the independence hypothesis ("if $X, Y, Z$ are independent").
   - [`Papers.arxiv_2306_13403.counterexample_hzy_coupled`](Papers/arxiv_2306_13403/ErrataCounterexamples.lean) exhibits a finitely supported coupling $\pi \in \mathrm{PMF}(\mathbb{Z} \times \mathbb{Z})$ assigning mass $1/2$ to $(0, 0)$, $1/4$ to $(0, 1)$, and $1/4$ to $(1, 0)$, with $Z = \pi_1$, $Y = \pi_2$, and $X = Z - Y$, for which $\sum_z p_Z(z)\, D_{\mathrm{KL}}(z - Y \Vert X) = \frac{3}{4}\log 3 - \frac{5}{8}\log 2 < \frac{3}{4}\log 3 - \frac{1}{2}\log 2 = \mathbf{H}(Z - Y) - \mathbf{H}(Y)$.
   - Under independence (as in v3), both the bound (`InformationTheory.pmfEntropy_subConv_sub_le_sum_mul_pmfKLDiv`) and the equality case (`InformationTheory.pmfEntropy_subConv_sub_eq_sum_mul_pmfKLDiv`) are proved in [`PaperLib/Combinatorics/Additive/EntropicRuzsaDistance.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/EntropicRuzsaDistance.lean).

2. **Independent vs. maximal entropic distance in Section 3, Lemma 3.1, Eq. (3.2)** *(resolved in v3)*:
   - In `arXiv:2306.13403v2`, Eq. (3.2) was stated with the maximal entropic distance $d^*_{\mathrm{ent}}(Z, Y)$ rather than $d_{\mathrm{ent}}(Z, Y)$. In `GMT-2026-revision.tex` (v3), Lemma 3.1 (Eq. (3.2)) and Proposition 1.2 (Eq. (1.5)) are stated with $d_{\mathrm{ent}}$ and the proof assumes independence.
   - [`Papers.arxiv_2306_13403.counterexample_lemma31_construction`](Papers/arxiv_2306_13403/ErrataLemma31.lean) works on $G = (\mathbb{Z}/2^{40}\mathbb{Z})^2 \times (\mathbb{Z}/2\mathbb{Z})$ with $A_1 = (\mathbb{Z}/2^{40}\mathbb{Z}) \times \{0\} \times \{0\}$, $A_2 = \{0\} \times (\mathbb{Z}/2^{40}\mathbb{Z}) \times \{1\}$, $p = \frac{15}{16} U_{A_1} + \frac{1}{16} U_{A_2}$, and $q = \frac{13}{16} U_{A_1} + \frac{3}{16} U_{A_2}$. At $C = 4$, the sublevel set is $S = A_1 \cup A_2$, yet $z = \frac{3}{16} U_{A_1} + \frac{13}{16} U_{A_2}$ supported on $S$ satisfies $4\, d_{\mathrm{ent}}(p, q) + \frac{\mathbf{H}(q) - \mathbf{H}(z)}{2} < d^*_{\mathrm{ent}}(z, q)$.
   - [`Papers.arxiv_2306_13403.exists_finset_entropicRuzsaDist_le`](Papers/arxiv_2306_13403/RandomVariablesToSets.lean) proves Lemma 3.1 verbatim as stated in v3 (alongside $d^*_{\mathrm{ent}}(Z, Y) \le (C + 2)k + \frac{1}{2}(\mathbf{H}(Y) - \mathbf{H}(Z))$ via Lemma 1.1(i)), and [`Papers.arxiv_2306_13403.exists_finset_maxEntropicRuzsaDist_and_sub_le`](Papers/arxiv_2306_13403/RandomVariablesToSets.lean) establishes Proposition 1.2 (in fact even with $d^*_{\mathrm{ent}}(U_S, Y)$).

3. **Middle norm in Section 5, Lemma 5.3, Eq. (5.12)** *(formerly Eq. (5.10) in v2; resolved in v3)*:
   - In `arXiv:2306.13403v2`, the hypothesis was written with an $\ell^2$ norm on the middle term ($\Vert p_1 - u_H \Vert_1 + \Vert p_2 - u_H \Vert_2 + \Vert p_3 - u_H \Vert_1 \le 1$). In `GMT-2026-revision.tex` (v3), Eq. (5.12) is fixed to the $\ell^1$ norm $\Vert p_1 - u_H \Vert_1 + \Vert p_2 - u_H \Vert_1 + \Vert p_3 - u_H \Vert_1 \le 1$.
   - [`Papers.arxiv_2306_13403.counterexample_lem_lp_l2_middle`](Papers/arxiv_2306_13403/ErrataCounterexamples.lean) constructs $p_1 = (5/16, 3/16, 5/16, 3/16)$, $p_2 = (1/2, 0, 1/2, 0)$, and $p_3 = (3/16, 5/16, 3/16, 5/16)$ on $H = \mathbb{Z}/4\mathbb{Z}$, showing that the v2 $\ell^2$ condition is insufficient.
   - [`Papers.arxiv_2306_13403.exists_coupling_of_sum_l1_le_one`](Papers/arxiv_2306_13403/NearUniformCoupling.lean) establishes Lemma 5.3 verbatim as stated in v3.

4. **Exponent in Appendix B Rényi entropy identity** *(resolved in v3)*:
   - In `arXiv:2306.13403v2`, the $\alpha = 1$ identity for $X = U_A + U'_A$ wrote $\exp(\mathbf{H}_1(X)) = e^{\sigma_{\mathrm{ent}}[A]} |A|$. In `GMT-2026-revision.tex` (v3), this is corrected to $\exp(\mathbf{H}_1(X)) = \sigma_{\mathrm{ent}}[A]\, |A|$.
   - [`Papers.arxiv_2306_13403.counterexample_renyi_exp_H1`](Papers/arxiv_2306_13403/ErrataCounterexamples.lean) verifies on $G = \mathbb{Z}$ with $A = \{0\}$ that $\exp(\mathbf{H}_1(U_A + U'_A)) = 1 \neq e$, and [`Papers.arxiv_2306_13403.renyi_identities_uniformFinset`](Papers/arxiv_2306_13403/ErrataCounterexamples.lean) proves the three Rényi identities $\exp(\mathbf{H}_0(X)) = |A + A|$, $\exp(\mathbf{H}_1(X)) = \sigma_{\mathrm{ent}}[A]\, |A|$, and $\exp(\mathbf{H}_2(X)) = |A|^4 / \mathrm{E}[A]$.

## Source & Attribution

- **Title**: *Sumsets and entropy revisited*
- **Author(s)**: Ben Green, Freddie Manners, Terence Tao
- **Copyright**: Copyright © 2024 Ben Green, Freddie Manners, Terence Tao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.13403 (`arXiv:2306.13403v3`); DOI: https://doi.org/10.1002/rsa.21252; Random Structures & Algorithms (2024), 1–33 (formalized from `GMT-2026-revision.tex`, `arXiv:2306.13403v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Finset.WeakPFRIntConjecture`, `Finset.F2PFRConjecture`, and `Finset.HasF2PFRCoveringExponent` (defined as `Prop` predicates in [`PaperLib/Combinatorics/Additive/PFRConjecture.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/PFRConjecture.lean) and passed as explicit hypotheses in [`EntropicPFR.lean`](Papers/arxiv_2306_13403/EntropicPFR.lean) and [`WeakPFR.lean`](Papers/arxiv_2306_13403/WeakPFR.lean)).

## Mathematical Scope & Verification Summary

Every theorem, proposition, lemma, and corollary in `GMT-2026-revision.tex` (`arXiv:2306.13403v3`) is formalized and proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms.

- **Open conjectures**: The Weak Polynomial Freiman–Ruzsa conjecture over $\mathbb{Z}$ (`Finset.WeakPFRIntConjecture`) and the Polynomial Freiman–Ruzsa conjecture over $\mathbb{F}_2$ (`Finset.F2PFRConjecture`, together with the covering-exponent predicate `Finset.HasF2PFRCoveringExponent`) are formalized as `Prop` predicates in [`PFRConjecture.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/PFRConjecture.lean). Both directions of the equivalence over $\mathbb{F}_2$ (`f2PFRConjecture_iff_entropic`) and the implication `Finset.F2PFRConjecture → Finset.WeakPFRIntConjecture` (`weakPFRIntConjecture_of_f2PFRConjecture`) are proved under standard Lean axioms.
- **Unconditional covering and dimension bounds**: Sanders–Konyagin covering exponents $c > 3$ (including Sanders's $c = 4$) are proved unconditionally under standard Lean axioms in [`PFRConjecture.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/PFRConjecture.lean) and specialized in [`WeakPFR.lean`](Papers/arxiv_2306_13403/WeakPFR.lean) (`exists_subset_realAffineDim_le_of_addConst_le_of_three_lt`, `exists_subset_realAffineDim_le_of_addConst_le_sandersKonyagin`) to derive the unconditional $\exp(-C (\log K)^{5/3 + \varepsilon}) |A|$ subset-dimension bound.
- **Non-vacuity and intended-domain witnesses**: Concrete Lean witnesses verify non-degeneracy of custom structures and hypotheses, including `skewDim_lt_realAffineDim_witness`, `skewDim_stdBasis_fin_two`, and `not_hasSkewDimLeIn_of_not_subset_witness` in [`AffineCoordSpace.lean`](Papers/arxiv_2306_13403/AffineCoordSpace.lean), `Finset.exists_punctured_f2_needs_two_cosets` in [`PFRConjecture.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/PFRConjecture.lean), and `InformationTheory.entropicDoublingFinset_singleton_zero_int` / `InformationTheory.entropicRuzsaDist_pair_int_pos` in [`EntropicRuzsaDistance.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/EntropicRuzsaDistance.lean).
- **Proof-step and historical notes**: One minor proof-step adjustment in the proof of Proposition 1.3 in `arXiv:2306.13403v3`, together with four historical notes from `arXiv:2306.13403v2` already resolved in `v3`, are documented with compiling Lean counterexamples in `## Formalization Notes`.

## Module Overview

### Shared Additive-Combinatorics Infrastructure (`PaperLib`)

| Module | Contents |
|:--- |:--- |
| [`PaperLib/Combinatorics/Additive/EntropicRuzsaDistance.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/EntropicRuzsaDistance.lean) | Finite-support discrete Shannon entropy, `PMF.uniformFinset`, additive/difference convolutions, grouping/submodularity, discrete KL divergence, Pinsker's inequality, `entropicRuzsaDist`, `maxEntropicRuzsaDist`, `entropicDoubling`, subgroup convolution formulas, and energy–entropy–doubling (Eq. (1.1) / Appendix B) |
| [`PaperLib/Combinatorics/Additive/PFRConjecture.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Additive/PFRConjecture.lean) | `Finset.realAffineDim`, `Finset.WeakPFRIntConjecture`, `Finset.HasF2PFRCoveringExponent`, `Finset.F2PFRConjecture`, equivalences, and unconditional Sanders–Konyagin covering bounds (`c > 3` and `c = 4`) |

### Paper Modules (`Papers/arxiv_2306_13403`)

| Module | Paper Section(s) | Main Formalized Results |
|:--- |:--- |:--- |
| [`Papers/arxiv_2306_13403/`](Papers/arxiv_2306_13403/) | Entry point | Public re-export of all paper modules |
| [`RandomVariablesToSets.lean`](Papers/arxiv_2306_13403/RandomVariablesToSets.lean) | Sec. 1.1, 2, 3, 4 | Lemma 1.1, Lemma 3.1, Proposition 1.2 (including cases (i)–(ii)), Proposition 1.4 |
| [`NearUniformCoupling.lean`](Papers/arxiv_2306_13403/NearUniformCoupling.lean) | Sec. 5 | Freiman `< 3/2` subgroup lemma, Lemma 5.1, Lemma 5.3 |
| [`SmallEntropicDoubling.lean`](Papers/arxiv_2306_13403/SmallEntropicDoubling.lean) | Sec. 1.1, 5 | Lemma 5.2, Proposition 1.3 |
| [`AffineCoordSpace.lean`](Papers/arxiv_2306_13403/AffineCoordSpace.lean) | Sec. 1.2 | `AffineCoordSpace`, `HasSkewDimLe`, `HasSkewDimLeIn`, `skewDim`, `skewDim_le_realAffineDim`, and separation witnesses |
| [`SkewDimension.lean`](Papers/arxiv_2306_13403/SkewDimension.lean) | Sec. 1.2, 6 | Bilinear Pálvölgyi–Zhelezov (Theorem 1.6) and unary Pálvölgyi–Zhelezov (Theorem 1.5) |
| [`ModTwoLatticeReduction.lean`](Papers/arxiv_2306_13403/ModTwoLatticeReduction.lean) | Sec. 7 | Lemma 7.1, Lemma 7.2, Lemma 7.4, lattice reduction, and torsion-free `< 3/2` doubling |
| [`DimensionManners.lean`](Papers/arxiv_2306_13403/DimensionManners.lean) | Sec. 1.2, 7 | Bipartite dimension reduction (Theorem 7.3) and Manners' theorem (Theorem 1.8) |
| [`EntropicPFR.lean`](Papers/arxiv_2306_13403/EntropicPFR.lean) | Sec. 1.2, 8 | Proposition 8.1, `1 ≤ c` for covering exponents, and Proposition 1.10 |
| [`WeakPFR.lean`](Papers/arxiv_2306_13403/WeakPFR.lean) | Sec. 1.2, 9 | Lemma 9.2, Lemma 9.1, Theorem 9.3, Theorem 1.11, unconditional Sanders–Konyagin bounds, Corollary 1.12 |
| [`ErrataLemma31.lean`](Papers/arxiv_2306_13403/ErrataLemma31.lean) | Sec. 3 | Historical v2 counterexample on `ZMod (2^40) × ZMod (2^40) × ZMod 2` showing why Eq. (3.2) uses `d_ent` rather than `d*_ent` at `C = 4` |
| [`ErrataCounterexamples.lean`](Papers/arxiv_2306_13403/ErrataCounterexamples.lean) | Sec. 5, App. A–B | Counterexample for the Proposition 1.3 proof step (Section 5, near Eq. (5.26)), plus historical v2 counterexamples (Eq. (A.18), Eq. (5.12), Appendix B) and Rényi identities |
