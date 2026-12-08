# Formalization of `arXiv:2305.00372v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Qingguo Li and Hualin Miao, *"The core compactly generated topology"* (`arXiv:2305.00372v1`, 2023-04-29), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *The core compactly generated topology*
- **Author(s)**: Qingguo Li, Hualin Miao
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2305.00372 (`arXiv:2305.00372v1`); arXiv math.GN (2023-04-29)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Theorem Correspondence

Every formalizable compiled result in `main.tex` is formalized inside `namespace Papers.arxiv_2305_00372` on canonical `Mathlib` and `PaperLib` carriers (`Topology.WithScott`, `TopologicalSpace.coreCompactlyGenerated`, `Topology.CoreCompactlyGeneratedSpace`, `TopologicalSpace.SubsetSelection.Completion`, `TopologicalSpace.SmythPowerSpace`, `TopologicalSpace.IsWellFilteredSpace`, `TopologicalSpace.IsOmegaWellFilteredSpace`, `TopologicalSpace.IsDSpace`, `Topology.CoreCompactSpace`) and exported via `Papers/arxiv_2305_00372/`:

| Source item (`main.tex`) | Lean module | Lean declaration(s) |
|:--- |:--- |:--- |
| Problem 1.1 (`main.tex:98-102`) | `Papers/arxiv_2305_00372/JiaCounterexample.lean` | `problem_escardo_lawson_simpson` |
| Remark 3.1 (, `main.tex:121-131`) | `Papers/arxiv_2305_00372/Section3Sober.lean` | `remark_transfinite` |
| Lemma 3.2 (, `main.tex:135-140`) | `Papers/arxiv_2305_00372/Section3Sober.lean` | `lemma_scott` |
| Standard sobrification $(X^s, \eta_X^s)$ (`main.tex:145-150`) | `Papers/arxiv_2305_00372/Section3Sober.lean` | `StandardSobrification`, `standardSobrificationUnit` |
| Proposition 3.3 (, `main.tex:152-161`) | `Papers/arxiv_2305_00372/Section3Sober.lean` | `proposition_core` |
| Jia's poset $P$, dcpo & $\mathbf{IRR}(\Sigma P)$ (`main.tex:163-317`) | `Papers/arxiv_2305_00372/JiaPoset.lean` | `JiaPoset`, `instPartialOrderJiaPoset`, `instIsDirectedCompleteJiaPoset`, `hirr_jiaPoset` |
| $\Sigma P$ non-sober & well-filtered (`main.tex:163, 317`) | `Papers/arxiv_2305_00372/JiaCounterexample.lean` | `not_quasiSober_withScott_jiaPoset`, `isWellFilteredSpace_withScott_jiaPoset` |
| Theorem 3.4 (`main.tex:318-323`) | `Papers/arxiv_2305_00372/JiaCounterexample.lean` | `theorem_jia_counterexample` |
| Lemma 4.1 (, `main.tex:345-373`) | `Papers/arxiv_2305_00372/Section4OmegaWF.lean` | `lemma_omega_well_filtered` |
| Standard $\omega$-well-filterification (`main.tex:377-382`) | `Papers/arxiv_2305_00372/Section4OmegaWF.lean` | `StandardOmegaWellFilterification`, `standardOmegaWellFilterificationUnit` |
| Proposition 4.2 (, `main.tex:383-388`) | `Papers/arxiv_2305_00372/Section4OmegaWF.lean` | `proposition_omega_continuous` |
| Theorem 4.3 (, `main.tex:389-398`) | `Papers/arxiv_2305_00372/Section4OmegaWF.lean` | `theorem_omega_well_filterification` |
| Standard $D$-completion $(X^d, \eta_X^d)$ (`main.tex:407-413`) | `Papers/arxiv_2305_00372/Section5Monotone.lean` | `StandardDCompletion`, `standardDCompletionUnit` |
| Theorem 5.1 (, `main.tex:417-419`) | `Papers/arxiv_2305_00372/Section5Monotone.lean` | `theorem_monotone_convergence` |
| Theorem 5.2 (`main.tex:421-423`) | `Papers/arxiv_2305_00372/Section5Monotone.lean` | `theorem_d_completion` |
| Lemma 5.3 (, `main.tex:425-430`) | `Papers/arxiv_2305_00372/Section5Monotone.lean` | `lemma_same` |
| Lemma 5.4 (, `main.tex:435-440`) | `Papers/arxiv_2305_00372/Section5Monotone.lean` | `lemma_coincide` |
| Theorem 5.5 (`main.tex:441-458`) | `Papers/arxiv_2305_00372/Section5Monotone.lean` | `theorem_smyth_power_core_scott` |
| Theorem 5.6 (Schalk corollary, `main.tex:460-462`) | `Papers/arxiv_2305_00372/Section5Monotone.lean` | `corollary_schalk` |
| Theorem 5.7 (Xu–Yang corollary, `main.tex:463-466`) | `Papers/arxiv_2305_00372/Section5Monotone.lean` | `corollary_xu_yang` |
| Proper containment remark (`main.tex:470`) | `Papers/arxiv_2305_00372/Section6Product.lean` | `not_coreCompactlyGeneratedSpace_prod_rat_opens` |
| Theorem 6.1 (`main.tex:472-500`) | `Papers/arxiv_2305_00372/Section6Product.lean` | `theorem_core_compact_iff_prod_core_compactly_generated` |

## Shared Prerequisites Added in `PaperLib/`

- `PaperLib/Topology/Convenient/CoreCompactGenerated.lean`: core-compactly generated spaces (`TopologicalSpace.coreCompactlyGenerated`, `Topology.UCoreCompactlyGeneratedSpace`, `Topology.CoreCompactlyGeneratedSpace`), cartesian closedness, Iwamura/Markowsky well-ordered chain openness for dcpos, Escardó–Lawson–Simpson Lemma 4.6 (`WithScott` is core-compactly generated), and Goubault-Larrecq Exercise 5.2.7 (`coreCompactSpace_iff_isOpen_eval_withScott_opens`).
- `PaperLib/Topology/DomainTopology/WellFilterification.lean`: well-filteredness, $\omega$-well-filteredness, and monotone convergence for the standard completions of `SubsetSelection.kf`, `SubsetSelection.kfOmega`, and `SubsetSelection.directed`, Escardó Lemmas 8.1–8.2, and Smyth power spaces (`SmythPowerSpace`) of locally compact and well-filtered spaces.
