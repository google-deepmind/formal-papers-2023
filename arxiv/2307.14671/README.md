# A Verified Efficient Implementation of the Weighted Path Order (`arXiv:2307.14671`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of René Thiemann and Elias Wenninger, *A Verified Efficient Implementation of the Weighted Path Order* (`arXiv:2307.14671v1`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A Verified Efficient Implementation of the Weighted Path Order*
- **Author(s)**: René Thiemann, Elias Wenninger
- **Copyright**: Copyright © 2023 René Thiemann and Elias Wenninger
- **Source**: https://arxiv.org/abs/2307.14671v1 (`arXiv:2307.14671v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers every mathematical definition, algorithm, soundness lemma, and complexity claim in Sections 2–4 of `arXiv:2307.14671v1` under `namespace Papers.arxiv_2307_14671`, together with a full proof of Yamada's reduction pair theorem cited in Section 3 and concrete ground witnesses inspired by Section 5:

- **Section 2 (Preliminaries)**: first-order terms, subterms, substitutions, contexts, reduction pairs (using `Cslib`'s `Relation.Terminating` and `Relation.UpTo`), precedences, and strict/non-strict lexicographic extensions.
- **Section 3 (Weighted Path Order & Example 1)**: recursive relational WPO (`wpoStrict`, `wpoWeak`), direct recursive executable `wpo`, Yamada's reduction pair theorem (`wpo_isReductionPair`), and the exponential call-count lower bound of Example 1 (at least `2^k` invocations of `(f^{n-k}(x), f^{n-k}(x))` and at least `2^n` recursive calls on `(f^n(x), f^n(x))`).
- **Section 4 (Efficient Memoized Implementation)**: indexed terms (`IndexedTerm`), consecutive subterm indexing (`indexTerm`) and Lemma `index_term` (`indexTerm_spec`), balanced-tree dictionary (`WpoMemo` via `Std.TreeMap`), `ValidMemory`, `MemoizeFun`, higher-order memoized combinators (`existsMem`, `forallMem`, `lexExtMem`) and their soundness lemmas (`existsMem_spec`, `forallMem_spec`, `lexExtMem_spec`), mutually recursive `wpoMem` / `wpoMain` and soundness Lemma `wpo_mem` (`wpoMem_spec`), top-level wrapper `wpoMemImpl` and Lemma `wpo_mem_impl` (`wpo_eq_wpoMemImpl`), memoized RPO instantiation (`rpoMem`, `rpoMemImpl`, `rpo_eq_rpoMemImpl`), and the polynomial call-count upper bounds (each subterm pair evaluated by `wpoMain` at most once, at most `|s| * |t|` invocations of `wpoMain`, and at most `1 + 3 * |s| * |t|` total invocations of `wpoMem`).
- **Section 5 (Evaluation)**: Section 5 reports empirical wall-clock runtime measurements of CeTA 2.44 vs. CeTA 2.45 (Figure 1), which are empirical benchmarks rather than mathematical theorems; `Witnesses.lean` formalizes a concrete instance of the Section 5 symbol signature and rule shape together with a non-trivial Knuth–Bendix weight reduction pair.

## Module Structure

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2307_14671/` | Root umbrella re-exporting all modules of the formalization. |
| `Papers/arxiv_2307_14671/Terms.lean` | `Term`, `Term.size`, `Subterm`, `Term.subst`, `TermContext`, `IsReductionPair`, `IsPrecedence`, `LexExtStrict`, `LexExtWeak`, `lexExt`. |
| `Papers/arxiv_2307_14671/WPO.lean` | Relational `wpoProp`/`wpoStrict`/`wpoWeak`, executable `wpo`, `wpo_spec`, RPO (`rpoProp`/`rpoStrict`/`rpoWeak`/`rpo`), and RPO-as-WPO identification. |
| `Papers/arxiv_2307_14671/ReductionPair.lean` | Yamada's reduction pair theorem (`wpo_isReductionPair`, `wpoStrict_terminating`, `wpo_upTo_le`, `wpo_subst_closed`, `wpoWeak_context_closed`), `rpo_isReductionPair`, and necessity counterexample `wpo_isReductionPair_requires_gt_le_ge`. |
| `Papers/arxiv_2307_14671/IndexedTerm.lean` | `Index`, `IndexedTerm`, `index`, `stored`, `unindex`, `indexTerm`, `unindex_indexTerm`, and Lemma `index_term` (`indexTerm_spec`). |
| `Papers/arxiv_2307_14671/Memo.lean` | `WpoMemo` (`Std.TreeMap`), `ValidMemory`, `MemoizeFun`, `existsMem`/`existsMem_spec`, `forallMem`/`forallMem_spec`, `lexExtMem`/`lexExtMem_spec`. |
| `Papers/arxiv_2307_14671/MemoWPO.lean` | `wpoMem`, `wpoMain`, Lemma `wpo_mem` (`wpoMem_spec`), `wpoMemImpl`, Lemma `wpo_mem_impl` (`wpo_eq_wpoMemImpl`), `rpoMem`, `rpoMemImpl`, `rpo_eq_rpoMemImpl`. |
| `Papers/arxiv_2307_14671/ExpExample.lean` | Example 1 exponential lower bound (`iterFunc`, `wpoTrace`, `example_exp_doubling`, `example_exp_lower_bound`, `example_exp_total_calls_ge`). |
| `Papers/arxiv_2307_14671/PolyBound.lean` | Memoized polynomial bounds (`TracedMemo`, `wpoMemTrace`, `wpoMemTrace_sim`, `wpoMemImpl_mainCalls_nodup`, `wpoMemImpl_mainCalls_le`, `wpoMemImpl_memCalls_le`, `rpoMemImpl_calls_le`). |
| `Papers/arxiv_2307_14671/Witnesses.lean` | Concrete Knuth–Bendix weight reduction pair (`sizeVarGt`, `sizeVarGe`), 4-symbol signature `ExampleSym`, and non-vacuity witnesses (`witness_wpo_isReductionPair`, `witness_wpoMemImpl_cases`). |

## Paper-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2307_14671.*`) |
| :--- | :--- |
| Section 2: Terms, subterms, reduction pair, precedence, `lex` (`main.tex:640–658`) | `Term`, `Subterm`, `IsReductionPair`, `IsPrecedence`, `LexExtStrict`, `LexExtWeak`, `lexExt`, `lexExt_fst_iff`, `lexExt_snd_iff` |
| Section 3: WPO definition (`main.tex:673–706`) | `wpoStrict`, `wpoWeak`, `wpoStrict_iff`, `wpoWeak_iff`, `wpo`, `wpo_spec` |
| Section 3: Yamada's reduction pair theorem (`main.tex:707–708`) | `wpoStrict_terminating`, `wpo_upTo_le`, `wpo_isReductionPair`, `wpo_isReductionPair_requires_gt_le_ge` |
| Example 1 (`main.tex:714–727`) | `iterFunc`, `wpoTrace`, `wpoTrace_fst_eq_wpo`, `example_exp_doubling`, `example_exp_lower_bound`, `example_exp_total_calls_ge` |
| Section 4: `indexed_term`, `index`, `stored`, `unindex`, `index_term` (`main.tex:747–767`) | `Index`, `IndexedTerm`, `index`, `stored`, `unindex`, `indexTerm`, `unindex_indexTerm` |
| Section 4: Lemma `index_term` (`main.tex:760`) | `indexTerm_spec` |
| Section 4: `wpo_mem` & `wpo_main` (`main.tex:778–795`) | `wpoMem`, `wpoMain`, `wpoMem_eq`, `wpoMain_eq` |
| Section 4: Polynomial `wpo_main` call bound (`main.tex:797–802`) | `wpoMemTrace`, `wpoMemTrace_sim`, `wpoMemImpl_mainCalls_nodup`, `wpoMemImpl_mainCalls_le`, `wpoMemImpl_memCalls_le` |
| Section 4: `valid_memory` (`main.tex:814–815`) | `ValidMemory`, `validMemory_empty`, `validMemory_insert` |
| Section 4: `memoize_fun` (`main.tex:858–860`) | `MemoizeFun`, `MemoizeFun.mono` |
| Section 4: `exists_mem`, `forall_mem`, `lex_ext_mem` & Lemma `exists_mem` (`main.tex:794–795, 826, 862–866`) | `existsMem`, `existsMem_spec`, `forallMem`, `forallMem_spec`, `lexExtMem`, `lexExtMem_spec` |
| Section 4: Lemma `wpo_mem` (`main.tex:871–877`) | `wpoMem_spec` |
| Section 4: `wpo_mem_impl` & Lemma `wpo_mem_impl` (`main.tex:883, 892`) | `wpoMemImpl`, `wpo_eq_wpoMemImpl`, `wpoMemImpl_spec` |
| Section 4: `rpo_mem` & `rpo_mem_impl` (`main.tex:896–901`) | `rpoStrict`, `rpoWeak`, `rpo`, `rpoMem`, `rpoMemImpl`, `rpo_eq_rpoMemImpl`, `rpoMemImpl_spec`, `rpo_isReductionPair`, `rpoMemImpl_calls_le` |

## Formalization Notes

- **Inclusion `gt ≤ ge` in Yamada's reduction pair theorem (`main.tex:673–708`, `arXiv:2307.14671v1`)**: Section 3 recalls Yamada's theorem under the hypotheses that `prec` is a precedence and `(gt, ge)` is a reduction pair where `gt` is transitive, `ge` is a preorder, and `t ≥ s` for every subterm `s` of `t`. Under those stated hypotheses alone, well-foundedness (`wpoStrict_terminating`), compatibility (`wpo_upTo_le`), transitivity, reflexivity, subterm property, and substitution closure all hold without further assumptions, but context closure of `wpoWeak` can fail when `gt` is not contained in `ge`. This is witnessed on standard Lean axioms by `Papers.arxiv_2307_14671.wpo_isReductionPair_requires_gt_le_ge` (over signature `Fin 3` and variables `Bool`), and the sharp repaired theorem `Papers.arxiv_2307_14671.wpo_isReductionPair` (and its corollary `rpo_isReductionPair`) includes the standard inclusion `∀ {s t}, gt s t → ge s t`.

## Implementation Notes

- **Dictionary representation**: The paper models the memoization dictionary via Isabelle's `('k, 'v) mapping` backed by red-black trees (`main.tex:738, 806`). Here we use Lean's verified balanced search tree `Std.TreeMap (Index × Index) (Bool × Bool) indexPairCmp`, providing logarithmic lookup and update with a lexicographic comparator on pairs of natural numbers.
- **Upstream library reuse**: `Terms.lean` reuses `Cslib.Foundations.Relation.Defs` (`Relation.Terminating`, `Relation.SN`, and `Relation.UpTo` for the reduction-pair compatibility condition `ge ∘ gt ∘ ge ≤ gt`).
