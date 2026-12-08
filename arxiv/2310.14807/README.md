# Formalization of `arXiv:2310.14807v8`: On Chaitin's Heuristic Principle and Halting Probability

> This formalization is of v8 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Saeed Salehi, *On Chaitin's Heuristic Principle and Halting Probability* (`arXiv:2310.14807v8`; Part II is joint work with Manizheh Jalilvand and Behzad Nikzad). All definitions, examples, lemmas, propositions, theorems, and corollaries across Parts I and II are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`.

Two theorems in Part II (Part II Theorem 4.3, `thm:dis`, and Part II Theorem 4.4, `thm:disagree-n`) omit the length-uniformity hypothesis used in their proofs; both counterexamples (including explicit universal refutations) to the literal unrestricted statements and the sharp length-uniform repairs (together with concrete Turing-complete instantiations) are formalized and documented in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *On Chaitin's Heuristic Principle and Halting Probability*
- **Author(s)**: Saeed Salehi (Part II joint with Manizheh Jalilvand and Behzad Nikzad)
- **Copyright**: Copyright © 2023 Saeed Salehi (Part II joint with Manizheh Jalilvand and Behzad Nikzad; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14807 (`arXiv:2310.14807v8`); arXiv math.LO (2026)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live in `namespace Papers.arxiv_2310_14807` under `Papers/arxiv_2310_14807/`.

| Module | Contents & Source Correspondence |
| --- | --- |
| `Papers/arxiv_2310_14807/Defs.lean` | Part I definitions: propositional and first-order entailment (`PropEntails`, `TheoryEntails`, `TheoryEquiv`, `deductiveClosure`), Chaitin's Heuristic Principle (`SatisfiesHP`, `SatisfiesHPInv`), the Equivalence Principle (`SatisfiesEP`), finite-valued weightings (`weightEval`, `weightModel`, `weightTop`, `weightBot`, `weightLower`, `weightUpper`, `weightThree`, `weightFour`, `weightFive`), binary signature sequences (`sigmaSeq`, `seqLe`), and series weightings (`weightV`, `sigmaAB`, `weightVAB`). Covers `def:hp`, `def:mu`, `def:botop`, `def:wv`, `prop:3,5`, `def:sn`, `def:sigma`, `def:ep`, `def:wdash`, `def:wab`. |
| `Papers/arxiv_2310_14807/ArithHierarchy.lean` | Part I §2.1 & §3 (`minmax`, `corollary1`, `thm:arith`, `corollary2`, `rem0`): universal `min`/`max` bounds (`W {⊤} ≤ W T ≤ W {⊥}`) for any `HP`-satisfying weighing (`satisfiesHP_min_max`), finite-range theorem for integer-valued `HP` weightings (`finite_range_of_satisfiesHP_intValued`), infinite and pseudo-dense hierarchy of finite consistent extensions of Robinson's `Q` (`exists_infinite_chain_robinsonQ`, `exists_finite_strictly_between_robinsonQ`, `exists_two_incomparable_between_robinsonQ`) and the `ℤ`-indexed Rosser chain (`exists_int_chain_between_robinsonQ_and_rosser`), constant-fiber theorem (`exists_infinite_const_of_satisfiesHP_intValued_arithmetic`), and arithmetical failure of `HP + EP` for integer-valued weightings. |
| `Papers/arxiv_2310_14807/HeuristicPrinciple.lean` | Part I §1, §2.2, and §3 (`prop:nohp`, `thm:m`, `thm:wv`, `prop:3,5`, `prop:sigma`, `lem`, `rem0`, `thm:wdash`, `thm:onwdash`): failure of Kolmogorov complexity (plain and prefix-free) and $\delta$-complexity to satisfy `HP` (`prop:nohp`, including concrete unboundedness of $K(x) - \lvert x \rvert$ via Kraft's inequality); soundness of `weightEval`, `weightModel` (`thm:m`), `weightLower`, `weightUpper`, `weightTop`, `weightBot` (`thm:wv`), and 3-/4-/5-valued weightings (`prop:3,5`, with value-attainment witnesses); failure of real-valued `HP⁻¹` via incomparable sentences; deductive-closure characterization; `prop:sigma`, `lem`, `rem0` (Chaitin's characteristic constant and impossibility of integer-valued `HP + EP` weightings); `thm:wdash` (`weightV` satisfies `HP + EP`); and `thm:onwdash` (`weightVAB` satisfies `HP + EP`, geometric-series examples in `(0, 1)` and `> 1`). |
| `Papers/arxiv_2310_14807/ComputabilityWeighing.lean` | Part I §3.1 (`thm:hpep`, `thm:noep`, `rem`): Cauchy-approximable (`IsComputableRealWeighing`) and exact (`IsExactComputableWeighing`) computable weightings; Post's theorem; impossibility of computable `HP + EP` weightings over undecidable classical logics (`thm:hpep`), instantiated on first-order arithmetic via Robinson's `Q` (`isUndecidable_empty_arithmetic`); computability of `weightV` over decidable logics; computable $(n+1)$-valued `HP`-satisfying weightings from $n$ pairwise non-equinumerous finite models over any finite language (`thm:noep`); and inductive `HP + EP` weighting `inductiveWeight` on enumerated theories (`rem`, selecting fresh values in the open interval between sub- and super-theory weights). |
| `Papers/arxiv_2310_14807/OmegaDefs.lean` | Part II definitions: nonempty binary strings `BinString` ($\boldsymbol\Sigma = \{\texttt{0},\texttt{1}\}^+$), prefix-freeness, `omegaVal` / `omegaReal` ($\varOmega_S$) and `omegaMeasure`, dyadic intervals `dyadicIoc` ($\mathbb{I}_\sigma$), non-terminating binary expansions `nonTermBinExp` and `unitIocMeasure`, normalized program measure `mhoMeasure` ($\mho$), length counts `countHaltingOfLen` ($\mathcal{N}(\ell)$), length-uniformity predicates (`IsLengthUniform`, `IsLengthUniformLe`), integer codes `intCode`, and a concrete Turing-complete prefix-free programming language (`partrecPrograms`, `partrecHalting`) based on `Nat.Partrec.Code`. Covers `def:sigma`, `def:omega-s`, `def:hp`, `def:omega-n`, `def:prefi`, `def:base2`, `def:iell`, `def:mho`, `def:Nl`, `def:int`. |
| `Papers/arxiv_2310_14807/OmegaMeasure.lean` | Part II §2–4 real-number probability results: concrete examples (`ex:omega-s`, `ex:prefixf`, `ex:base2`, `rem:base2`, `ex:iell`), binary expansion uniqueness for $\mathbb{N}^+$ and $(0, 1]$, dyadic interval characterization (`mem_dyadicIoc_iff_hasBinPrefix`), `lem:big`, Lebesgue-measure proof of Kraft's inequality (`prop:kraft`) and converse failure, strict bound $\varOmega_{\mathbb{P}} < 1$ (`lem:pi`, instantiated on `partrecPrograms`), probability measure verification for $\mho$ (`def:mho`), and interpretation of $\varOmega_S$ and Chaitin's $\boldsymbol\Omega$ as probabilities of events on real numbers in $(0, 1]$ (`lem:prob`, `cor:prob`). |
| `Papers/arxiv_2310_14807/HaltingProbability.lean` | Part II §1 Motivation (`sec:mp`: `str10`, `str11`, `mot_fin_E_eq_half`, `mot_inf_E_le_half`, `Eᶜ` comparisons), §4 (`lem:agree`, `def:Nl`, fixed-length halting probability and length decomposition of $\boldsymbol\Omega$, counterexamples, universal refutations `not_forall_*`, and sharp length-uniform repairs for Part II Theorem 4.3 / `thm:dis` and Part II Theorem 4.4 / `thm:disagree-n`, both general and instantiated on `partrecHalting`), and §5.1 (`subs:sug`: `def:int`, `ex:int`, bijectivity and examples of integer codes, `geomPosMeasure` with even/odd probabilities $1/3$ and $2/3$, base-3 Kraft inequality and measure, and general sequence-induced probability measures on $\mathbb{N}^+$ and $\boldsymbol\Sigma$). |

## Verification

Build and check all modules from the repository root:

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2310_14807
```

## Formalization Notes

This note records minor omissions in the literal theorem statements of two results in Part II of Saeed Salehi (joint work with Manizheh Jalilvand and Behzad Nikzad), *On Chaitin's Heuristic Principle and Halting Probability* (`arXiv:2310.14807v8`, `arxiv-CHP+Omega-zml.tex`), together with the corresponding counterexamples and sharp repairs formalized under standard Lean axioms.

### 1. Part II Theorem 4.3 (`thm:dis`, `arxiv-CHP+Omega-zml.tex:1424-1431`)

- **Compiled statement**: *"The halting probability of input-free programs, under any probability measure on $\boldsymbol\Sigma$, is less than $\boldsymbol\Omega$."*
- **Issue**: The literal quantification over *any* discrete probability measure on $\boldsymbol\Sigma = \{\texttt{0}, \texttt{1}\}^+$ omits two hypotheses that are used in the proof (`arxiv-CHP+Omega-zml.tex:1432-1469`):
  1. **Length-uniformity** (`IsLengthUniform`): the proof defines a single number $\boldsymbol\pi_\ell$ for the probability of *any* string of length $\ell$ (reflecting fair-coin bit generation conditioned on length). Without length-uniformity, a discrete probability measure on $\boldsymbol\Sigma$ can concentrate mass on halting programs — for example, a Dirac point mass on a single halting program $p_0 \in \mathbb{H}$ gives $\mu(\mathbb{H}) = 1 > \boldsymbol\Omega$, and a weighted restriction plus point mass on a non-halting string gives exact equality $\mu(\mathbb{H}) = \boldsymbol\Omega$.
  2. **At least two distinct halting lengths**: in Case (1) (`arxiv-CHP+Omega-zml.tex:1452`), the strict inequality $\mathcal{N}(m) 2^{-m} < \boldsymbol\Omega$ uses the existence of some $\ell \neq m$ with $\mathcal{N}(\ell) > 0$. If all halting programs had the same length $m$, then the length-uniform measure supported on strings of length $m$ would yield $\mu(\mathbb{H}) = \boldsymbol\Omega$.
- **Formalized counterexamples** (proved under standard Lean axioms in `Papers/arxiv_2310_14807/HaltingProbability.lean`):
  - `Papers.arxiv_2310_14807.exists_probMeasure_halting_gt_omegaVal` and `Papers.arxiv_2310_14807.not_forall_probMeasure_halting_lt_omegaVal` (and concrete instantiations `Papers.arxiv_2310_14807.exists_probMeasure_partrecHalting_gt_omegaVal`, `Papers.arxiv_2310_14807.not_forall_probMeasure_partrecHalting_lt_omegaVal`, giving $\mu(\mathbb{H}) = 1 > \boldsymbol\Omega$).
  - `Papers.arxiv_2310_14807.exists_probMeasure_halting_eq_omegaVal` (and concrete instantiation `Papers.arxiv_2310_14807.exists_probMeasure_partrecHalting_eq_omegaVal`, giving $\mu(\mathbb{H}) = \boldsymbol\Omega$).
  - `Papers.arxiv_2310_14807.exists_lengthUniform_singleLength_eq_omegaVal` (a length-uniform measure achieving equality on a single-length set).
- **Formalized sharp repair**:
  - `Papers.arxiv_2310_14807.lengthUniform_halting_le_omegaVal` proves $\mu(\mathbb{H}) \le \boldsymbol\Omega$ for every length-uniform probability measure $\mu$ on $\boldsymbol\Sigma$.
  - `Papers.arxiv_2310_14807.lengthUniform_halting_lt_omegaVal` proves the strict inequality $\mu(\mathbb{H}) < \boldsymbol\Omega$ for every length-uniform probability measure $\mu$ on $\boldsymbol\Sigma$ whenever $\boldsymbol\Omega < \infty$ and $\mathbb{H}$ contains halting programs of at least two distinct lengths, following the proof in `arxiv-CHP+Omega-zml.tex:1432-1469`.
  - `Papers.arxiv_2310_14807.lengthUniform_partrecHalting_lt_omegaVal` instantiates the repaired theorem on the concrete Turing-complete prefix-free halting set `partrecHalting`.

### 2. Part II Theorem 4.4 (`thm:disagree-n`, `arxiv-CHP+Omega-zml.tex:1513-1520`)

- **Compiled statement**: *"For sufficiently large $n$'s, the halting probability of all the input-free programs with length $\leqslant n$, under any probability measure on $\boldsymbol\Sigma_{\leqslant n}$, is less than $\sum^{|p|\leqslant n}_{p\textrm{ halts}}2^{-|p|}$."*
- **Issue**: While the preceding paragraph (`arxiv-CHP+Omega-zml.tex:1509`) explicitly notes the two-distinct-lengths threshold ($\exists i \neq j \le n$ with $\mathcal{N}(i), \mathcal{N}(j) > 0$), the statement again omits **length-uniformity** (`IsLengthUniformLe`) on $\boldsymbol\Sigma_{\leqslant n}$. Without length-uniformity, discrete probability measures on $\boldsymbol\Sigma_{\leqslant n}$ can achieve both $\mu(\mathbb{H}_{\leqslant n}) = 1 > \varOmega_{\mathbb{H}_{\leqslant n}}$ and $\mu(\mathbb{H}_{\leqslant n}) = \varOmega_{\mathbb{H}_{\leqslant n}}$.
- **Formalized counterexamples** (proved under standard Lean axioms in `Papers/arxiv_2310_14807/HaltingProbability.lean`):
  - `Papers.arxiv_2310_14807.exists_probMeasureLe_halting_gt_omegaVal` and `Papers.arxiv_2310_14807.not_forall_probMeasureLe_halting_lt_omegaVal` (and `Papers.arxiv_2310_14807.exists_probMeasureLe_partrecHalting_gt_omegaVal`, `Papers.arxiv_2310_14807.not_forall_threshold_probMeasureLe_partrecHalting_lt_omegaVal`).
  - `Papers.arxiv_2310_14807.exists_probMeasureLe_halting_eq_omegaVal` (and `Papers.arxiv_2310_14807.exists_probMeasureLe_partrecHalting_eq_omegaVal`).
- **Formalized sharp repair**:
  - `Papers.arxiv_2310_14807.lengthUniformLe_halting_le_omegaVal` proves $\mu(\mathbb{H}_{\leqslant n}) \le \varOmega_{\mathbb{H}_{\leqslant n}}$ for every length-uniform probability measure on $\boldsymbol\Sigma_{\leqslant n}$.
  - `Papers.arxiv_2310_14807.lengthUniformLe_halting_lt_omegaVal` proves the strict inequality $\mu(\mathbb{H}_{\leqslant n}) < \varOmega_{\mathbb{H}_{\leqslant n}}$ under length-uniformity whenever $\mathbb{H}$ contains halting programs of at least two distinct lengths $\le n$.
  - `Papers.arxiv_2310_14807.exists_threshold_lengthUniformLe_partrecHalting_lt_omegaVal` instantiates the repaired bounded-length theorem on `partrecHalting` for all sufficiently large $n$.
