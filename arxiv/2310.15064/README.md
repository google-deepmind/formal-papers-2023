# Power-Free Complementary Binary Morphisms (`arXiv:2310.15064v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Power-free complementary binary morphisms*
- **Author(s)**: Jeffrey Shallit, Arseny M. Shur, Stefan Zorcic
- **Copyright**: Copyright © 2024 Jeffrey Shallit, Arseny M. Shur, Stefan Zorcic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.15064 (`arXiv:2310.15064v3`, compiled source `arxiv3.tex`); DOI: https://doi.org/10.1016/j.jcta.2024.105910; Journal of Combinatorial Theory, Series A
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

This formalization covers all definitions, constructions, intermediate lemmas, propositions, theorems, remarks, and alternative `Walnut`-style verifications in `arxiv3.tex` (`arXiv:2310.15064v3`) inside `namespace Papers.arxiv_2310_15064` (exported by `Papers/arxiv_2310_15064/`). Every result is proved directly in Lean 4 **under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)** with no external axiom pillars and no external `Walnut` oracle calls:

- **Reused canonical carriers**: words and morphic sequences build on `List.IsPowerFreeWord`, `List.IsStrictPowerFreeWord`, `List.HasBoundedPeriod`, `List.IsFactorOfInf`, `WordMorphism`, `TauCeti.DFAO`, `TauCeti.IsAutomatic`, `TauCeti.thueMorse`, `TauCeti.thueMorseMorphism`, Büchi definability (`FirstOrder.Buchi.formulaDFA`, `Nat.buchiLanguage`, `Nat.IsPRecognizable`), asymptotic density (`ProbabilityTheory.HasAsymptoticDensity`), and Markov unichain convergence (`Matrix.IsUnichain`, `ProbabilityTheory.IsStochasticMatrix`), together with the paper-independent infinite-word power-freeness and pseudoperiodicity definitions and the Meleshko–Ochem–Shallit–Shan conjectures added in `PaperLib/Combinatorics/Words/Pseudoperiodic.lean`.
- **Conditional conjecture reduction**: Meleshko–Ochem–Shallit–Shan Conjecture 34 and its coprime specialization are represented as named `Prop` predicates (`InfiniteWord.MeleshkoPseudoperiodicConjecture`, `InfiniteWord.MeleshkoPseudoperiodicCoprimeConjecture`), and `meleshko_coprime_implies_all` proves the implication unconditionally under standard Lean axioms. Section 4's open problem on the interval $(7/3)^+ \le \alpha < 3$ (`arxiv3.tex:1210–1211`) is a speculative conjecture mentioned in the discussion rather than a theorem proved in the paper.
- **Compiled-source repairs**: Four statements in `arXiv:2310.15064v3` that are false as written under the paper's standing assumptions (`o:necessary`, the $k = 1$ boundary of `l:intersection`, missing $2^n$ shift scaling in `t:TMfact3free`(b), and the unreversed inner word and reversal-symmetry claim in Section 3.2) are documented with compiling counterexamples and sharp repairs in [Formalization Notes](#formalization-notes). Because `(truncTM k).reverse ≠ truncTM k` for $k \ge 3$ (`not_truncTM_reverse_eq`), the Section 3.2 proof (`isExtPowerFreeMorphism_three_plus_truncTM_walnut`) verifies `check0100` and `check1000` directly alongside the five words `0001`, `0010`, `0011`, `0101`, `0110` and complement symmetry (`truncTM_expand_bitCompl`).

## Module Map

| Module | Mathematical Contents |
| :--- | :--- |
| `PaperLib/Combinatorics/Words/Pseudoperiodic.lean` | Infinite-word `IsPowerFreeInf`, `IsStrictPowerFreeInf`, `IsPseudoperiodic`, and Meleshko–Ochem–Shallit–Shan conjectures |
| `Papers/arxiv_2310_15064/` | Root module publicly exporting all 16 submodules |
| `Papers/arxiv_2310_15064/Defs.lean` | `ExtReal` ($\hat{\mathbb{R}}$), `critExp`, power-freeness for words and morphisms, named morphisms (`tmMorph`, `thetaMorph`, `truncTM`, `clipTM`, `clipFactorMorph`, `gMorph`, `rhoMorph`, `psiMorph`), sequences `xSeq`/`ySeq`, `hc3DFA`, `xDFAO`, `yDFAO` |
| `Papers/arxiv_2310_15064/MuAndKobayashi.lean` | Thue's theorem (1912), `t:muexponents`, Kobayashi's criterion (`t:kobayashi`), and minimality (`l:minkobayashi` via `IsLeast`) |
| `Papers/arxiv_2310_15064/BaseCubefree.lean` | `(18/7)⁺`-freeness and cubefreeness of `gMorph`, `rhoMorph`, and `psiMorph` (`r:3uniform`) |
| `Papers/arxiv_2310_15064/ErrataWitnesses.lean` | Counterexamples and sharp repairs for `o:necessary`, `l:intersection` (`k = 1`), and Section 3.2's reversal claims |
| `Papers/arxiv_2310_15064/SevenThirds.lean` | `(7/3)`-free Restivo–Salemi factorization and classification of `α`-free binary morphisms on `[2⁺, 7/3]` (`t:73free`) |
| `Papers/arxiv_2310_15064/TruncatedTMLemmas.lean` | `l:blocks`, `l:intersection` (sharp), `l:nointernal`, and `l:periods` |
| `Papers/arxiv_2310_15064/TruncatedTM.lean` | Critical exponents of `truncTM k` (`t:exponents`) and `t:3plusfree` |
| `Papers/arxiv_2310_15064/ClippedBase.lean` | `HasClippedCubefreeShape`, reversal/complement symmetries, executable period checkers, small-period elimination |
| `Papers/arxiv_2310_15064/ClippedShape.lean` | Marker localization, `l:cubefree`, `(3 - 1 / \|v|)⁺`-free strengthening, and `l:notcubefree` |
| `Papers/arxiv_2310_15064/ClippedTM.lean` | `t:TMfact3free` (with `k = 22` witness and repaired shift scaling), odd `m ≥ 5` almost-3-freeness, `t:comp3free`, and first proof of `t:3free_lengths` |
| `Papers/arxiv_2310_15064/BelowThree.lean` | Unconditional proof of `t:below3`(a), Kobayashi `(b3)` witness `clipTM 12 9`, and `t:below3`(b) |
| `Papers/arxiv_2310_15064/WalnutThreePlusWords.lean` | Direct `3⁺`-freeness of non-constant 4-letter `truncTM k` expansions (`isThreePlusFree_truncTM_expand_of_four`) without importing `TruncatedTM` |
| `Papers/arxiv_2310_15064/WalnutThreePlus.lean` | Section 3.2 `Walnut` predicates (`ndmodkPred`, `h0001Pred..h1000Pred`, `tpsa_empty`, `tpsb_iff`) and independent `kobayashi_bool` proof of `t:3plusfree` (`α = 3⁺`) |
| `Papers/arxiv_2310_15064/AutomatonChar.lean` | BHMV Büchi–DFA translation, `Walnut` warm-up checks (`l:blocks`, `l:intersection`, `l:periods`), `t:automaton` (`hc3DFA`), Markov chain stationary distribution and density `1/3`, suffix `100`, and `meleshko_coprime_implies_all` |
| `Papers/arxiv_2310_15064/TwistedTMSeqs.lean` | Automaticity and LSB/MSB automata for `xSeq` and `ySeq`, `ySeq` fixed point and uniqueness, overlap-freeness, prefix-suffix laws, and `HasClippedCubefreeShape` |
| `Papers/arxiv_2310_15064/TwistedTM.lean` | Section 3.3 `thm6a_walnut_check`, `thm6b_walnut_check`, Kobayashi-derived `f_k`/`g_k` cubefreeness, and second proof of `t:3free_lengths` |

## Source-to-Lean Result Index

| Source Item (`arxiv3.tex`) | Lean Declaration(s) |
| :--- | :--- |
| Thue (1912), Theorem 1 (`arxiv3.tex:216–218`) | `thue_tmMorph_two_plus_free` |
| Theorem `t:muexponents` (`arxiv3.tex:223–225`) | `tmMorph_extPowerFree` |
| Observation `o:necessary` (`arxiv3.tex:243–245`) | Counterexamples `not_obs_necessary_uniform`, `not_obs_necessary_distinct_heads`; sharp `2⁺` repair `two_plus_free_nontrivial_ends` |
| Theorem `t:kobayashi` (`arxiv3.tex:248–260`) | `kobayashi_theorem`, `kobayashi_bool` |
| Theorem `t:73free` & length corollary (`arxiv3.tex:264–269`) | `seven_thirds_free_morphisms`, `seven_thirds_uniform_lengths`, `exists_uniform_seven_thirds_free_iff` |
| Theorem `t:3free_lengths` (`arxiv3.tex:272–274`) | `exists_cubefree_uniform_binary` (`ClippedTM`), `exists_cubefree_uniform_binary_twisted` (`TwistedTM`) |
| Theorem `t:3plusfree` (`arxiv3.tex:300–302`) | `exists_complementary_alpha_free` (`TruncatedTM`), `isExtPowerFreeMorphism_three_plus_truncTM_walnut` (`WalnutThreePlus`) |
| Theorem `t:comp3free` (`arxiv3.tex:316–318`) | `exists_cubefree_complementary_iff` |
| Theorem `t:below3` (`arxiv3.tex:328–334`) | `no_almostThreeFree_three_uniform`, `no_almostThreeFree_six_uniform`, `exists_complementary_lt_three_free` |
| Theorem `t:exponents` (`arxiv3.tex:365–369`) | `critExp_truncTM`, `critExp_truncTM_of_ge_three`, `critExp_truncTM_le_three_of_lt_three` |
| Lemma `l:blocks` (`arxiv3.tex:376–382`) | `block_occurrences_tm_pow_ne`, `block_occurrences_tm_pow_eq`, `walnut_lemma11_*` |
| Lemma `l:intersection` (`arxiv3.tex:387–390`) | `kPrefix_intersection_ge`, `kPrefix_intersection_eq_iff`, `not_exists_intersection_eq_one`, `walnut_lemma12_*` |
| Lemma `l:nointernal` (`arxiv3.tex:413–416`) | `not_internal_kPrefix_concat` |
| Lemma `l:periods` (`arxiv3.tex:422–433`) | `tm_factor_period_length_le`, `kPrefix_proper_period_bound`, `walnut_tmper_*` |
| Theorem `t:TMfact3free` (`arxiv3.tex:559–568`) | `not_cubefree_clipTM_three_mul_two_pow`, `exists_cubefree_clipTM_iff`, `isCubefree_clipTM_mod_eight_eq_*`, `not_cubefree_clipTM_twenty_two_shift_erratum` |
| Lemma `l:cubefree` (`arxiv3.tex:572–579`) | `isCubefree_clipFactorMorph`, `isAlmostThreeFree_clipFactorMorph` |
| Lemma `l:notcubefree` (`arxiv3.tex:610–613`) | `not_isCubefree_clipFactorMorph_of_prefix_or_suffix` |
| Remark `r:3uniform` (`arxiv3.tex:691–694`) | `isCubefree_rhoMorph`, `isCubefree_psiMorph` |
| Lemma `l:minkobayashi` (`arxiv3.tex:716–718`) | `exists_isLeast_kobayashiCondC`, `exists_isLeast_kobayashi`, `exists_plus_rat_le_of_kobayashi`, `exists_lt_three_of_kobayashi_three` |
| Section 2.3 `(b3)` witness (`arxiv3.tex:730–731`) | `clipTM_twelve_nine_violates_kobayashi_b3`, `clipTM_six_nine_satisfies_kobayashi_b3` |
| BHMV theorem (`arxiv3.tex:769–773`) | `bhmv_formulaDFA`, `bhmv_sentence_iff_start_mem_accept` |
| Section 3.2 `check0001..check1000`, `tpsa`, `tpsb` | `check_walnut_five_three_plus`, `check_walnut_0100_1000`, `tpsa_empty`, `tpsb_iff`, `truncTM_reverse_identity` |
| Theorem `t:automaton` & remarks (`arxiv3.tex:1021–1071`) | `isCubefree_truncTM_succ_iff_hc3DFA`, `tendsto_hc3MarkovMatrix_pow`, `hasAsymptoticDensity_cubefree_truncTM_succ`, `isCubefree_truncTM_mod_eight_eq_five_from_automaton` |
| Section 3.3 `x`, `y`, `f_k`, `g_k` (`arxiv3.tex:1078–1183`) | `xDFAO_isAutomatic`, `xMsdDFAO_eval_msdBits`, `ySeq_eq_twisted`, `ySeq_unique`, `yDFAO_isAutomatic`, `yMsdDFAO_eval_msdBits`, `thm6a_walnut_check`, `thm6b_walnut_check`, `isCubefree_fSeqMorph_mod_twelve`, `isCubefree_gSeqMorph_mod_twelve` |
| Section 4 pseudoperiodic reduction (`arxiv3.tex:1223–1225`) | `meleshko_coprime_implies_all` |

## Formalization Notes

The following discrepancies were identified when formalizing Jeffrey Shallit, Arseny M. Shur, and Stefan Zorcic, *Power-free complementary binary morphisms* (`arXiv:2310.15064v3`, compiled source `arxiv3.tex`). Each item below is accompanied by a verified Lean 4 counterexample satisfying all standing assumptions of the paper and a repaired statement proved under standard Lean axioms inside `namespace Papers.arxiv_2310_15064`.

1. **Observation `o:necessary` (`arxiv3.tex:243–245`) and its application to Theorem `t:below3`(a) (`arxiv3.tex:700`)**
   - *Source statement*: "If a morphism $h$ is $\alpha$-free for a non-integer $\alpha \in \hat{\mathbb{R}}$, then $h$ is uniform, and for every pair of distinct letters $a,b$ from the domain of $h$, the words $h(a)$ and $h(b)$ have distinct first letters and distinct last letters."
   - *Discrepancy*: Both conclusions fail for non-integer exponents $\alpha > 3$ even for non-erasing binary morphisms:
     - Uniformity fails for `morphNonUnif` ($0 \mapsto 0010$, $1 \mapsto 1$), which is $3^+$-free (`isExtPowerFreeMorphism_three_plus_morphNonUnif` in `Papers/arxiv_2310_15064/ErrataWitnesses.lean`, with $3^+ \notin \mathbb{Z}$ by `three_plus_not_int`), yet maps $0$ and $1$ to words of lengths $4$ and $1$ (`not_obs_necessary_uniform`, `not_forall_obs_necessary_uniform`).
     - Distinct first letters fail even among uniform non-erasing binary morphisms: `morphSameFirst` ($0 \mapsto 001$, $1 \mapsto 010$) is $3$-uniform and $(7/2)$-free (`isExtPowerFreeMorphism_seven_halves_morphSameFirst`, with $7/2 \notin \mathbb{Z}$ by `seven_halves_not_int`), yet both images begin with $0$ (`not_obs_necessary_distinct_heads`, `not_forall_obs_necessary_distinct_heads`).
   - *Repair*: For nontrivial $2^+$-free (overlap-free) binary morphisms, all conclusions of `o:necessary` hold (`two_plus_free_nontrivial_ends` in `ErrataWitnesses.lean`). In `Papers/arxiv_2310_15064/BelowThree.lean`, Theorem `t:below3`(a) (`no_almostThreeFree_three_or_six_uniform`, `no_almostThreeFree_three_uniform`, `no_almostThreeFree_six_uniform`) is proved directly for all $1 < \alpha < 3$ without invoking Observation `o:necessary`.

2. **Lemma `l:intersection` (`arxiv3.tex:387–390`)**
   - *Source statement*: For every $k \ge 1$, if a word $u$ with $|u| > k$ begins and ends with a $k$-prefix, then $|u| \ge 3k/2$, and equality is attained if and only if $k$ is a power of $2$.
   - *Discrepancy*: At $k = 1 = 2^0$, $3k/2 = 3/2$ is non-integral, so no finite word $u$ satisfies $|u| > 1$ and $2|u| = 3 \cdot 1$ (`not_exists_intersection_eq_one` in `ErrataWitnesses.lean`).
   - *Repair*: `kPrefix_intersection_ge` and `kPrefix_intersection_eq_iff` in `Papers/arxiv_2310_15064/TruncatedTMLemmas.lean` prove $|u| \ge 3k/2$ for all $k \ge 1$ and that equality $2|u| = 3k$ is attained if and only if $k = 2^n$ with $n \ge 1$.

3. **Theorem `t:TMfact3free` (b) (`arxiv3.tex:564`)**
   - *Source statement*: For $k = m \cdot 2^n$ ($m$ odd, $n \ge 0$) with $m \equiv 3 \pmod 8$ and $m \ne 3$, "either $f_{k-5,k}$ or $f_{k-4,k}$ is cubefree."
   - *Discrepancy*: Unlike items (a) and (d) ($f_{4\cdot 2^n,k}$ and $f_{6\cdot 2^n,k}$), item (b) omits the factor $2^n$ on the starting position. At $m = 11$, $n = 1$, $k = 22$, neither $f_{17,22}$ (`clipTM 17 22`, prefix $00$) nor $f_{18,22}$ (`clipTM 18 22`, prefix $0101$) is cubefree (`not_cubefree_clipTM_twenty_two_shift_erratum` in `Papers/arxiv_2310_15064/ClippedTM.lean`).
   - *Repair*: Applying the paper's own lifting step $f_{\ell,m} \mapsto f_{\ell \cdot 2^n, m \cdot 2^n}$ (`arxiv3.tex:679`), `isCubefree_clipTM_mod_eight_eq_three` in `ClippedTM.lean` proves that either $f_{(m-5)\cdot 2^n,\, m\cdot 2^n}$ or $f_{(m-4)\cdot 2^n,\, m\cdot 2^n}$ is cubefree for all $n \ge 0$ (agreeing with $f_{k-5,k}$ or $f_{k-4,k}$ when $n = 0$, recorded in `isCubefree_clipTM_mod_eight_eq_three_zero`).

4. **Section 3.2 morphism reversal identity and reversal-symmetry reduction (`arxiv3.tex:897–902`)**
   - *Source statement*: Defines $h^R(a) = h(a)^R$, states "$h(w) = (h^R(w))^R$" (`arxiv3.tex:898`), and combines this with $h_k(w) = \overline{h_k(\overline{w})}$ to reduce the fourteen $3^+$-free length-$4$ binary words to five words $\{0001, 0010, 0011, 0101, 0110\}$.
   - *Discrepancy*: First, omitting the inner reversal on $w$ yields a false identity: for $h = h_3$ ($0 \mapsto 011$, $1 \mapsto 100$) and $w = 01$, $h_3(01) = 011100 \ne 100011 = (h_3^R(01))^R$ (`not_reverse_identity_truncTM_three` in `ErrataWitnesses.lean`). Second, even with the corrected identity $h(w) = (h^R(w^R))^R$, reversal relates $h_k(w)$ to $h_k^R(w^R)$ rather than $h_k(w^R)$ because $(h_3)^R \ne h_3$ (`not_truncTM_reverse_eq` in `ErrataWitnesses.lean`), so complement symmetry reduces the $14$ words to $\{0001, 0010, 0011, 0100, 0101, 0110, 1000\}$ rather than five words.
   - *Repair*: `truncTM_reverse_identity` in `Papers/arxiv_2310_15064/WalnutThreePlus.lean` proves the corrected identity $h(w) = (h^R(w^R))^R$ for every word morphism $h$, and `check_walnut_0100_1000` checks `0100` and `1000` directly alongside `check_walnut_five_three_plus` to complete `isExtPowerFreeMorphism_three_plus_truncTM_walnut`.
