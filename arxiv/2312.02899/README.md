# Ultra hypercyclicity and its connections to mixing properties

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Martin Liu, David Walmsley, and James Xue, *Ultra hypercyclicity and its connections to mixing properties* (`arXiv:2312.02899v4`, 2023, revised `2025-11-19`).

## Formalization Notes

The notes below record three compiled-source discrepancies identified while formalizing Martin Liu, David Walmsley, and James Xue, *Ultra hypercyclicity and its connections to mixing properties* (`arXiv:2312.02899v4`, revised `2025-11-19`, `main.tex`), together with compiling Lean counterexamples and repairs. Uncompiled draft blocks (`comment` environments, `%`-comments, and draft text after `\end{document}`) are out of scope and are neither formalized nor listed here.

### 1. Contradictory Modifier in the Statement of Theorem 2.12

- **Source location**: `main.tex`, lines 461–463 (`arXiv:2312.02899v4`, `2025-11-19`).
- **Note**: The compiled theorem statement literally reads:
  > *"There exists an **ultra hypercyclic** weighted backward shift on $c_0$ and $\ell^p$, $1\leq p<\infty$, which is strongly hypercyclic but **neither ultra hypercyclic nor mixing**."*
  The initial qualifier *"ultra hypercyclic"* directly contradicts the concluding condition *"neither ultra hypercyclic nor mixing"*. (As confirmed by Section 1 item (ix) at `main.tex:163` and the proof at `main.tex:464–525`, the intended wording omits the leading *"ultra hypercyclic"*.)
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2312_02899.not_exists_literal_diamond_example` in [`StrongHypercyclicity.lean`](Papers/arxiv_2312_02899/StrongHypercyclicity.lean) proves `¬ ∃ w hw_pos hw_bdd, ...` for the literal conjunction on $C_0(\mathbb{N}, \mathbb{C})$ and $\ell^p(\mathbb{N}, \mathbb{C})$ ($1 \le p < \infty$).
- **Formalized statement**: Removing the contradictory leading modifier yields `Papers.arxiv_2312_02899.stronglyHypercyclic_not_ultraHypercyclic_not_mixing_example` (instantiated across all `[RCLike 𝕜]` and $1 \le p < \infty$ in `dyadicWeight_stronglyHypercyclic_not_ultraHypercyclic_not_mixing`), witnessed by the dyadic-recursive weight sequence `Papers.arxiv_2312_02899.dyadicWeight`.

### 2. Strict Lower-Bound Inequality in the Proof of Theorem 2.7

- **Source location**: `main.tex`, line 334 (`arXiv:2312.02899v4`, `2025-11-19`).
- **Note**: For the block-constructed weight sequence $w$ (`Papers.arxiv_2312_02899.blockWeight`) and $n_k = s_{2k+1}$ (`blockCumLen (2 * k + 1)`), the proof claims the strict inequality
  $$\inf_{i, k \in \mathbb{N}_{\ge 1}} M_i^{n_k} > \frac{1}{2}.$$
  In fact, the infimum equals $1/2$: immediately after block $b_{2k+1}$ ends at $s_{2k+1}$, block $b_{2k+2}$ begins with $s_{2k+1}$ ones followed by a single $1/2$ at index $2 s_{2k+1} + 1$. Taking $i = s_{2k+1} + 2$ yields $M_{s_{2k+1}+2}^{s_{2k+1}} = 1 \cdots 1 \cdot \frac{1}{2} = \frac{1}{2}$ for every $k$.
- **Formal Lean counterexample**:
  - `Papers.arxiv_2312_02899.blockProd_blockWeight_attains_half` proves `blockProd blockWeight (blockCumLen (2 * k + 1) + 2) (blockCumLen (2 * k + 1)) = 2⁻¹` for all `k : ℕ`.
  - `Papers.arxiv_2312_02899.iInf_blockProd_blockWeight_eq_half` and `not_half_lt_iInf_blockProd_blockWeight` (surfaced in `blockWeight_iInf_eq_half_erratum`) prove that the joint infimum equals `2⁻¹` and refute `2⁻¹ < ⨅ q, ...`.
- **Formalization**: The non-strict bound $1/2 \le M_i^{n_k}$ proved in `half_le_blockProd_blockWeight_cumLen_odd` yields $\inf_{i,k} M_i^{n_k} = 1/2 > 0$ (`pos_iInf_blockProd_blockWeight_cumLen_odd`), which is all that Theorem 2.6(iii) requires (`blockWeight_ultraHypercyclic_not_mixing`).

### 3. Dyadic Index Choice Inequality in the Proof of Theorem 2.12

- **Source location**: `main.tex`, line 514 (`arXiv:2312.02899v4`, `2025-11-19`).
- **Note**: With $a = 1/4$ and arbitrary $\varepsilon \in (0, 1/4)$, the proof instructs choosing a positive integer $k \ge 1$ such that
  $$2^{k-1} \le (4\sqrt{\varepsilon})^{-1} < 2^k.$$
  Whenever $\varepsilon \in (1/16, 1/4)$ (for instance, $\varepsilon = 1/8$), one has $(4\sqrt{\varepsilon})^{-1} < 1 \le 2^{k-1}$ for every integer $k \ge 1$, so no such $k \ge 1$ exists (while at the endpoint $\varepsilon = 1/16$, $k = 1$ satisfies $2^0 \le 1 < 2^1$).
- **Formal Lean counterexample**: `Papers.arxiv_2312_02899.not_exists_pos_nat_dyadic_pow_between_sqrt` (surfaced as `dyadic_sqrt_choice_erratum`) proves `8⁻¹ ∈ Set.Ioo (0 : ℝ) (1 / 4)` together with `¬ ∃ k : ℕ, 1 ≤ k ∧ (2 : ℝ) ^ (k - 1) ≤ (4 * Real.sqrt (8⁻¹ : ℝ))⁻¹ ∧ (4 * Real.sqrt (8⁻¹ : ℝ))⁻¹ < (2 : ℝ) ^ k`.
- **Formalization**: Selecting $k \in \mathbb{N}$ via $4^{-(k+2)} \le \varepsilon < 4^{-(k+1)}$ (with $a_0 = 1$, $a_{k+1} = 4 a_k + 1$, giving $M_1^{a_k} = 2^{k+1}$ and $\inf_i M_i^{a_k} \ge 4^{-(k+1)}$) yields both $(4\sqrt{\varepsilon})^{-1} \le 2^k < 2^{k+1}$ and $\varepsilon < 4^{-(k+1)}$ for every $\varepsilon \in (0, 1/4)$, as verified in `Papers.arxiv_2312_02899.dyadicWeight_sufficient_SH`.

### Routine Formalization Conventions

For completeness, the following routine mathematical conventions are made explicit in the Lean statements without altering the paper's mathematical content:
- In Remark 2.2 (`main.tex:207–209`), the underlying topological vector space or Fréchet space is nontrivial (`[Nontrivial X]`), as reflected by the proof's choice of a nonzero vector $x \in X$.
- In Diagram 1 (`main.tex:134–147`), implications terminating at `IsHypercyclic` via Birkhoff's transitivity theorem carry `[TopologicalSpace.SeparableSpace X]`, matching Definition 1.1 (`main.tex:111`).
- In Proposition 2.10 (`main.tex:354–356`), $\limsup_{n\to\infty}(\inf_i M_i^n) > 0$ is formulated in `EReal` so that sequences with unbounded infima (such as $w \equiv 2$) satisfy the condition without real-valued $\limsup$ truncation (`stronglyHypercyclic_pos_limsup_iInf_c0`, `exists_pos_freq_le_iInf`).

## Source & Attribution

- **Title**: *Ultra hypercyclicity and its connections to mixing properties*
- **Authors**: Martin Liu, David Walmsley, James Xue
- **Source**: [https://arxiv.org/abs/2312.02899](https://arxiv.org/abs/2312.02899) (`arXiv:2312.02899v4`, 2023, revised `2025-11-19`)
- **Copyright**: Copyright © 2025 Martin Liu, David Walmsley, James Xue (retained by the original authors under CC BY 4.0)
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of warranties**: Adapted materials are provided as-is without warranties of any kind (see Section 5 of CC BY 4.0).
- **Adaptation notice**: These Lean 4 modules ([`Papers/arxiv_2312_02899/`](Papers/arxiv_2312_02899/) and `Papers/arxiv-2312.02899/*.lean`) together with [`README.md`](README.md) are an AI-generated formalization adapted from the source preprint.
- **Non-endorsement notice**: No endorsement by the original authors or licensor is implied.

## Scope & Formalization Summary

This formalization covers all compiled mathematical definitions, implications, criteria, characterizations, and separating examples in Sections 1 and 2 of `main.tex` (lines 84–544, up to `\end{document}`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and zero `sorry`s, zero external axioms, and zero unproved postulates.

Scope boundaries and notes:
- Uncompiled draft blocks (`comment` environments), `%`-commented lines, and draft text after `\end{document}` are excluded.
- Open problems (Question 1.3 at `main.tex:167–169` on strong hypercyclicity vs. weak mixing, Question 2.13 at `main.tex:530–532` on whether the weight conditions of Proposition 2.10 are also sufficient for strong hypercyclicity, and Question 2.14 at `main.tex:536–538` on SOT-density/$G_\delta$ structure) are open research questions rather than asserted theorems.
- Three compiled-source statement/proof discrepancies (contradictory modifier in the literal statement of Theorem 2.12, strict vs. attained infimum $1/2$ in the proof of Theorem 2.7, and the dyadic index inequality in the proof of Theorem 2.12) are formally resolved with compiling counterexamples in `## Formalization Notes`.

## Section-to-Module Mapping

| Source section & items | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (`main.tex:97–171`): return sets, Birkhoff transitivity, Def. 1.1, Rem. 1.2, Diagram 1 | [`Definitions.lean`](Papers/arxiv_2312_02899/Definitions.lean) | `birkhoff_transitivity_frechet`, `isStronglyHypercyclic_iff_compl_singleton_subset`, `isUltraHypercyclic_iff_exists_iUnion_iInter`, `isHypermixing_iff_iUnion_iInter`, `isSupermixing_iff_closure_iUnion_iInter`, `diagram_implications_frechet`, `exists_nontrivial_separable_frechet_hypermixing` |
| Section 2 (`main.tex:201–218`): Thm. 2.1, Rem. 2.2, Prop. 2.3 | [`Definitions.lean`](Papers/arxiv_2312_02899/Definitions.lean) | `ultraHypercyclicityCriterion`, `ultraHypercyclicityCriterion_frechet`, `ultraHypercyclic_not_injective`, `ultraHypercyclic_implies_weaklyMixing` |
| Section 2 (`main.tex:319–336`, `465–524`): block-constructed & dyadic-recursive weights | [`WeightConstructions.lean`](Papers/arxiv_2312_02899/WeightConstructions.lean) | `blockCumLen`, `blockList`, `blockWeight`, `iInf_blockProd_blockWeight_eq_half`, `dyadicWeight`, `aSeq`, `dyadicWeight_sufficient_SH`, `blockProd_dyadicWeight_shift_sq`, `not_pos_iInf_blockProd_dyadicWeight` |
| Section 2 (`main.tex:224–337`) & Section 1(viii): shifts, Eqs. (2)–(3), Thm. 2.4, Lem. 2.5, Thm. 2.6, Thm. 2.7 | [`UltraHypercyclicity.lean`](Papers/arxiv_2312_02899/UltraHypercyclicity.lean) | `shift_forward_formula_c0`, `shift_forward_formula_lp`, `weight_product_formula`, `topologicallyMixing_necessary_c0`, `topologicallyMixing_necessary_lp`, `hypermixing_tfae_c0`, `hypermixing_tfae_lp`, `basisVector_tendsto_iff_forall_c0`, `basisVector_tendsto_iff_forall_lp`, `ultraHypercyclicFor_tfae_c0`, `ultraHypercyclicFor_tfae_lp`, `ultraHypercyclic_not_mixing_example`, `exists_ultraHypercyclic_not_mixing_complex` |
| Section 2 (`main.tex:341–526`) & Section 1(ix): Thm. 2.8, Prop. 2.9, Prop. 2.10, Prop. 2.11, Thm. 2.12 | [`StrongHypercyclicity.lean`](Papers/arxiv_2312_02899/StrongHypercyclicity.lean) | `stronglyHypercyclic_iff_c0`, `stronglyHypercyclic_iff_lp`, `ansari_necessary_c0`, `ansari_necessary_lp`, `stronglyHypercyclic_pos_limsup_iInf_c0`, `stronglyHypercyclic_iInf_not_summable_lp`, `stronglyHypercyclic_sufficient_c0`, `stronglyHypercyclic_sufficient_lp`, `not_exists_literal_diamond_example`, `dyadicWeight_stronglyHypercyclic_not_ultraHypercyclic_not_mixing`, `stronglyHypercyclic_not_ultraHypercyclic_not_mixing_example`, `exists_stronglyHypercyclic_not_ultraHypercyclic_complex` |
| Umbrella re-export | [`Papers/arxiv_2312_02899/`](Papers/arxiv_2312_02899/) | Re-exports all four modules above |

## Verification

Build and check the complete formalization from the repository root with:

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2312_02899'
```
